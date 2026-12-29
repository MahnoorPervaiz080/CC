# CC
## Assignment 02: Multi-Tier Web Stack Screenshots

### 1. HTTPS Browser Verification
Nginx reverse proxy successfully serving traffic over HTTPS using a self-signed SSL certificate (`https://13.229.50.182`), forwarding requests to the backend Apache servers.
<img width="876" height="501" alt="WhatsApp Image 2026-12-29 at 9 23 59 PM" src="https://github.com/user-attachments/assets/9724636f-f69a-4a6e-8b57-60160e38358f" />

### 2. Custom 404 Error Page
Accessing a non-existent path (`https://13.229.50.182/does-not-exist`) returns the custom Nginx 404 error page using `proxy_intercept_errors on;`.
<img width="1068" height="615" alt="image" src="https://github.com/user-attachments/assets/5db75756-29a9-4c56-bb47-73fa70c9cc46" />
<img width="1024" height="759" alt="image" src="https://github.com/user-attachments/assets/84d5f8ec-b751-4965-af09-c990e63c9472" />


### 3. AWS EC2 Backend 1 Stopped
Backend 1 (`i-07ec6d9bec10e034d`, `cc-assign02-backend-1`) manually stopped in the AWS EC2 console (`ap-southeast-1`) to simulate a server failure.
<img width="1600" height="766" alt="WhatsApp Image 2026-12-29 at 9 24 51 PM" src="https://github.com/user-attachments/assets/4f12281d-b962-435e-b4cd-afd36c3b4cea" />

### 4. Backend Failover (Backend 2 Responding)
Refreshing `https://13.229.50.182` while Backend 1 is stopped automatically fails over to Backend 2 (`i-023d4e2c5cbdc75cd`, `10.0.1.46`) with zero downtime.
<img width="876" height="501" alt="image" src="https://github.com/user-attachments/assets/f6ce2966-9ce1-4d4e-9e51-693a3b9c038a" />

terrform and cli configuration
<img width="885" height="795" alt="image" src="https://github.com/user-attachments/assets/8bc52f9d-67f5-4ef3-85b5-a4fbf7413eb6" />
<img width="1600" height="898" alt="image" src="https://github.com/user-attachments/assets/e033975f-3289-4bea-b630-e0683da2cc37" />
<img width="855" height="820" alt="image" src="https://github.com/user-attachments/assets/edad8166-84e1-4b52-9b23-e133aee01f7f" />

backend config
<img width="856" height="777" alt="image" src="https://github.com/user-attachments/assets/a0c0981b-912e-4cbe-aae8-665f431d619e" />
<img width="840" height="493" alt="image" src="https://github.com/user-attachments/assets/d8a2f589-6167-44ae-ac2d-f4c1b0447bf5" />
<img width="844" height="766" alt="image" src="https://github.com/user-attachments/assets/2692c9db-1ce1-4378-8231-7b1ac0766b0b" />
<img width="1024" height="759" alt="image" src="https://github.com/user-attachments/assets/91c7e3ea-88e7-45ea-ace5-9f149410f40b" />
<img width="1005" height="768" alt="image" src="https://github.com/user-attachments/assets/933153df-8b2f-4df7-97b2-16e7ff5ab8af" />

destroying
<img width="796" height="577" alt="image" src="https://github.com/user-attachments/assets/3b0f70e2-9874-418e-b09f-0548e6b87fe2" />
<img width="822" height="606" alt="image" src="https://github.com/user-attachments/assets/75bf491f-1fdf-4243-9e98-f549720c4dd3" />








