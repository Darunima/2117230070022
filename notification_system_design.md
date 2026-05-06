# Notification System Design

## Overview

This project is a scalable notification management system designed for handling student notifications related to placements, results, and events. The system supports REST APIs, priority-based notifications, filtering, unread tracking, and frontend visualization.

---

# Technology Stack

## Backend
- Node.js
- Express.js
- REST API Architecture

## Frontend
- React.js
- Axios
- Responsive UI Design

## Additional Components
- Logging Middleware
- UUID-based notification IDs
- In-memory notification storage
- Priority-based notification sorting

---

# Features

## Backend Features
- RESTful API implementation
- Notification CRUD operations
- Logging middleware
- Pagination support
- Filtering by notification type
- Unread notification count
- Priority-based notification handling
- Error handling and validation

## Frontend Features
- Notification dashboard
- Create notification form
- Filter notifications by type
- Mark notifications as read
- Delete notifications
- Responsive user interface
- Real-time notification display simulation

---

# Notification Types

| Type | Priority |
|------|-----------|
| Placement | High |
| Result | Medium |
| Event | Low |

---

# REST API Endpoints

## Get All Notifications

```http
GET /api/notifications
```

### Query Parameters

| Parameter | Description |
|-----------|-------------|
| page | Page number |
| limit | Number of notifications |
| type | Filter by notification type |

---

## Get Notification By ID

```http
GET /api/notifications/:id
```

---

## Create Notification

```http
POST /api/notifications
```

### Request Body

```json
{
  "student_id": 1042,
  "type": "Placement",
  "message": "Amazon hiring drive"
}
```

---

## Mark Notification As Read

```http
PATCH /api/notifications/:id/read
```

---

## Delete Notification

```http
DELETE /api/notifications/:id
```

---

## Get Unread Notification Count

```http
GET /api/notifications/:student_id/unread/count
```

---

# Database Design

## Suggested Database
PostgreSQL

## Notifications Table Schema

```sql
CREATE TABLE notifications (
    id UUID PRIMARY KEY,
    student_id INT NOT NULL,
    type VARCHAR(50) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    priority_score FLOAT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

# Performance Optimization

## Indexing

```sql
CREATE INDEX idx_notifications_student_read_created
ON notifications(student_id, is_read, created_at);
```

## Optimization Techniques
- Pagination
- Redis caching
- Lazy loading
- Composite indexing
- WebSocket-based updates

---

# Scalability Improvements

The system can be scaled using:
- Redis Pub/Sub
- RabbitMQ or Kafka
- Worker-based asynchronous processing
- Read replicas
- Database partitioning

---

# Priority Inbox Design

Notifications are sorted based on:
1. Notification priority
2. Timestamp
3. Unread status

Priority order:
- Placement
- Result
- Event

---

# Frontend Design

The frontend dashboard supports:
- Viewing notifications
- Filtering notifications
- Creating notifications
- Deleting notifications
- Marking notifications as read

The UI is responsive and optimized for both desktop and mobile devices.

---

# Project Structure

```text
2117230070022
│
├── logging_middleware
│   └── logger.js
│
├── notification_app_be
│   ├── controllers
│   ├── middleware
│   ├── routes
│   │   └── notificationRoutes.js
│   ├── server.js
│   ├── package.json
│   └── package-lock.json
│
├── notification_app_fe
│   ├── src
│   │   ├── App.jsx
│   │   └── App.css
│
├── notification_system_design.md
└── .gitignore
```

---

# Future Enhancements

- JWT Authentication
- Database integration
- Real-time WebSocket notifications
- Push notifications
- Email notification service
- Dark mode support
- Search functionality

---

# Conclusion

The notification system is designed to provide a scalable and efficient platform for managing student notifications. The architecture supports extensibility, optimized query handling, responsive frontend interaction, and scalable backend processing.
