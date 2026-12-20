package com.dao;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.UUID;

import org.bson.Document;
import org.bson.types.ObjectId;

import com.bean.UserBean;
import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Updates;

public class DBConnection {
	private static volatile MongoClient client;

	private DBConnection() {
	}

	private static MongoDatabase database() {
		MongoClient current = client;
		if (current == null) {
			synchronized (DBConnection.class) {
				current = client;
				if (current == null) {
					String uri = System.getenv("MONGODB_URI");
					if (uri == null || uri.trim().isEmpty()) {
						throw new IllegalStateException("Set the MONGODB_URI environment variable to your Atlas connection string.");
					}
					uri = uri.trim();
					if (uri.length() >= 2 && ((uri.startsWith("\"") && uri.endsWith("\""))
							|| (uri.startsWith("'") && uri.endsWith("'")))) {
						uri = uri.substring(1, uri.length() - 1).trim();
					}
					if (!uri.startsWith("mongodb://") && !uri.startsWith("mongodb+srv://")) {
						throw new IllegalStateException("MONGODB_URI must start with mongodb+srv:// or mongodb://. Check the .env value; do not include MONGODB_URI= twice.");
					}
					if (uri.contains("<") || uri.contains(">")) {
						throw new IllegalStateException("MONGODB_URI still contains template placeholders. Replace them with the values from MongoDB Atlas.");
					}
					client = current = MongoClients.create(uri);
				}
			}
		}

		String databaseName = System.getenv("MONGODB_DATABASE");
		if (databaseName == null || databaseName.trim().isEmpty()) {
			databaseName = "miniproject";
		}
		return current.getDatabase(databaseName);
	}

	private static MongoCollection<Document> collection(String name) {
		return database().getCollection(name);
	}

	public static void close() {
		MongoClient current = client;
		if (current != null) {
			current.close();
			client = null;
		}
	}

	public static Document authenticate(String role, String email, String password) {
		return collection(role).find(Filters.and(
				Filters.eq("email", email),
				Filters.eq("password", password))).first();
	}

	public static boolean register(String role, UserBean user) {
		MongoCollection<Document> users = collection(role);
		if (users.find(Filters.eq("email", user.getEmail())).first() != null) {
			return false;
		}
		Document document = new Document("name", user.getName())
				.append("email", user.getEmail())
				.append("age", user.getAge())
				.append("gender", user.getGen())
				.append("password", user.getPass())
				.append("city", user.getCity())
				.append("createdAt", new Date());
		users.insertOne(document);
		return true;
	}

	public static void addBlock(String previousHash, String hash, String data) {
		Date timestamp = new Date();
		collection("blockchain").insertOne(new Document("prehash", previousHash)
				.append("hash", hash)
				.append("data", data)
				.append("da", timestamp.toString())
				.append("timestamp", timestamp));
	}

	public static void addActivity(String email, String activity, String time) {
		collection("activity").insertOne(new Document("email", email)
				.append("activity", activity)
				.append("timestamp", time));
	}

	public static boolean saveUpload(String fid, String hash, String email, String filename,
			String contentType, byte[] encryptedData, String fileKey, byte[] encryptionKey) {
		collection("upload").insertOne(new Document("fid", fid)
				.append("hash", hash)
				.append("email", email)
				.append("filename", filename)
				.append("contenttype", contentType)
				.append("data", encryptedData)
				.append("filekey", fileKey)
				.append("en_key", encryptionKey)
				.append("timestamp", new Date()));
		return true;
	}

	public static Document getUpload(String fid, String fileKey) {
		return collection("upload").find(Filters.and(
				Filters.eq("fid", fid),
				Filters.eq("filekey", fileKey))).first();
	}

	public static boolean deleteFile(String fid) {
		return collection("upload").deleteOne(Filters.eq("fid", fid)).getDeletedCount() > 0;
	}

	public static List<Document> getMyFiles(String email) {
		return collection("upload").find(Filters.eq("email", email)).into(new ArrayList<Document>());
	}

	public static List<Document> getAllFiles() {
		return collection("upload").find().into(new ArrayList<Document>());
	}

	public static List<Document> getAllHash(String previousHash, String hash) {
		return collection("blockchain").find(Filters.and(
				Filters.eq("prehash", previousHash),
				Filters.eq("hash", hash))).into(new ArrayList<Document>());
	}

	public static String getFileContent(String hash) {
		StringBuilder content = new StringBuilder();
		String currentHash = hash;
		for (int i = 0; i < 3 && currentHash != null; i++) {
			Document block = collection("blockchain").find(Filters.eq("hash", currentHash)).first();
			if (block == null) {
				break;
			}
			content.append(block.getString("data"));
			Document next = collection("blockchain").find(Filters.eq("prehash", currentHash)).first();
			currentHash = next == null ? null : next.getString("hash");
		}
		return content.toString();
	}

	public static String getFileContent1(String previousHash, String hash) {
		return getFileContent(hash);
	}

	public static List<Document> getAllRequest(String email) {
		return collection("request").find(Filters.eq("to1", email)).into(new ArrayList<Document>());
	}

	public static boolean approveRequest(String fid, String rid) {
		return collection("request").updateOne(
				Filters.and(Filters.eq("fid", fid), Filters.eq("rid", rid)),
				Updates.set("requests", "Approved")).getModifiedCount() > 0;
	}

	public static String getkey(String fid) {
		Document upload = collection("upload").find(Filters.eq("fid", fid)).first();
		return upload == null ? null : upload.getString("filekey");
	}

	public static List<Document> getApprovedRequests(String email) {
		return collection("request").find(Filters.and(
				Filters.eq("to1", email),
				Filters.eq("requests", "Approved"))).into(new ArrayList<Document>());
	}

	public static List<Document> getMyRequestedFiles(String email) {
		return collection("ukeys").find(Filters.eq("to1", email)).into(new ArrayList<Document>());
	}

	public static List<Document> getOwnerDetails() {
		return collection("owner").find().into(new ArrayList<Document>());
	}

	public static List<Document> getUserDetails() {
		return collection("user").find().into(new ArrayList<Document>());
	}

	public static List<Document> getBlocksInfo() {
		return collection("blockchain").find().into(new ArrayList<Document>());
	}

	public static void sendRequest(String to, String from, String fid) {
		String rid = new ObjectId().toHexString();
		collection("request").insertOne(new Document("_id", rid)
				.append("rid", rid)
				.append("to1", to)
				.append("from", from)
				.append("fid", fid)
				.append("requests", "Pending")
				.append("timestamp", new Date()));
	}

	public static void sendKey(String from, String to, String fid, String key) {
		if (key == null) {
			throw new IllegalArgumentException("Cannot share a key for an unknown file.");
		}
		collection("ukeys").insertOne(new Document("_id", UUID.randomUUID().toString())
				.append("from", from)
				.append("to1", to)
				.append("fid", fid)
				.append("filekey", key)
				.append("timestamp", new Date()));
	}
}
