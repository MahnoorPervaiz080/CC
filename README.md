# CC
## Assignment 02: Multi-Tier Web Stack Screenshots

### 1. HTTPS Browser Verification
Nginx reverse proxy successfully serving traffic over HTTPS using a self-signed SSL certificate (`https://13.229.50.182`), forwarding requests to the backend Apache servers.
<img width="876" height="501" alt="WhatsApp Image 2026-12-29 at 9 23 59 PM" src="https://github.com/user-attachments/assets/9724636f-f69a-4a6e-8b57-60160e38358f" />

### 2. Custom 404 Error Page
Accessing a non-existent path (`https://13.229.50.182/does-not-exist`) returns the custom Nginx 404 error page using `proxy_intercept_errors on;`.
<img width="1068" height="615" alt="image" src="https://github.com/user-attachments/assets/5db75756-29a9-4c56-bb47-73fa70c9cc46" />

### 3. AWS EC2 Backend 1 Stopped
Backend 1 (`i-07ec6d9bec10e034d`, `cc-assign02-backend-1`) manually stopped in the AWS EC2 console (`ap-southeast-1`) to simulate a server failure.
<img width="1600" height="766" alt="WhatsApp Image 2026-12-29 at 9 24 51 PM" src="https://github.com/user-attachments/assets/4f12281d-b962-435e-b4cd-afd36c3b4cea" />

### 4. Backend Failover (Backend 2 Responding)
Refreshing `https://13.229.50.182` while Backend 1 is stopped automatically fails over to Backend 2 (`i-023d4e2c5cbdc75cd`, `10.0.1.46`) with zero downtime.
<img width="1600" height="766" alt="WhatsApp Image 2026-12-29 at 9 24 51 PM" src="https://github.com/user-attachments/assets/ec564929-8e1c-4fc2-bc84-cf6144633c87" />
