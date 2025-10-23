
# 🧩 Keycloak Custom Theme

This project provides a simple starting point for customizing the **Keycloak login theme**.  
You can freely edit the CSS and preview changes locally using Docker.

---

## 🎨 How to Customize

1. **Clone this repository**
   ```bash
   git clone https://github.com/deanvons/keycloak-custom-theme
   cd keycloak-custom-theme
   ```

2. **Edit the CSS**
   - Open `custom/login/resources/css/login.css`
   - See the inline comments for common color and background changes
   - Note: The **form layout and structure** are inherited from the **base theme**,  
     so many color and form updates are done by overidding class shown at the bottom of the page. You can also inspect the classes to override in the browser once you are running the custom theme

---

## 🚀 How to Build and Run Locally

1. **Build the Docker image**
   ```bash
   docker build -t keycloak-with-custom-theme .
   ```

2. **Run the container**
   ```bash
   docker run -p 8080:8080 -e KC_BOOTSTRAP_ADMIN_USERNAME=admin -e KC_BOOTSTRAP_ADMIN_PASSWORD=admin keycloak-with-custom-theme start-dev --http-port=8080 --http-relative-path=/
   ```

3. **Access the Admin Console**
   - Visit: [http://localhost:8080/admin](http://localhost:8080/admin)
   - Log in using the credentials you defined above (`admin / admin`)

---

## ⚙️ Apply the Custom Theme

1. Create a **new Realm** in Keycloak.  
2. Go to **Realm Settings → Themes → Login Theme → _custom_**  
   and click **Save**.
3. Confirm it works:
   - Navigate to  
     `Clients → account-console → Home URL`  
     (e.g. `http://localhost:8080/realms/demo/account/`)
   - You should see your **custom login page** with the new styling. This is the same login form that your frontend will be redirected to.

![example](./assets/customtheme.png)

---

## 💡 Notes

- This setup uses an **in-memory H2 database**, so all data resets when you restart the container.
- To persist data, configure a PostgreSQL or other external database via `KC_DB` environment variables.
- When ready, you can **push this image to Azure Container Registry (ACR)** and deploy it to **Azure App Service**.

---

## 🧱 Folder Structure

```
custom/
└── login/
    └── resources/
        ├── css/
        │   └── login.css        # Main stylesheet for your theme
        └── img/
            └── tinhat.jpg       # Example background image / optional
```

---

## 🧰 Example: Quick CSS Tweaks

You can easily change key colors in `login.css` using the variables or directly

```css

/* Define your color palette */
:root {
  --custom-primary-color: #F15946;    
  --custom-secondary-color: #0C090D;  
  --custom-accent-color: #F9C22E; 
  --custom-light-color: #D7F9F1;
}

/* Background color or image */
.login-pf body {
  background: #003B36 url(../img/tinhat.jpg) no-repeat center center fixed;
  background-size: cover;
}

/* Primary button color iverride base theme classes like .pf-c-button.pf-m-primary*/ 
.pf-c-button.pf-m-primary {
  background-color: var(--custom-primary-color) !important;
  border-color: var(--custom-primary-color) !important;
}
```

---

**Enjoy your customized Keycloak login theme!**