Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585533;
	b=LVYG2Zc+opRIBbECxVtfNR97mTVMyJkIKjR9ZvJE5Jcr0CKnoXdz9chTe/VCyPRyE285
	 YpiTk3CILdvjgVFpwvSAMtF2UY93kSxXA1wm/GSkVDH1+7VUDBLb0dhl8FjMyAx0Vp0Wz
	 mSSfp/jE3qAk9qMSEpnFrnECjPGMVoJob/+zQcDSFF2qWayDU7dIm97mi2KZ3wFZn9ZIg
	 C3Lu/NHzvhYb0HkmyEEAK7i9W+X/wYCSJFAGuBEWThUPQNj68eMIkHMaMeIzc8wSuq+SR
	 bPnZA9/aGhiKhwUmeWdTUjEU+SziFuHk34BBm9MlMSQjHb7A+TPG2/6RNqTj2JgAL1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EA7eEcoxgI7V8ZLUkSgazW8/EHXP1Yw9xtZuLk2pWOM=;
	b=W+5uwjxc5VZ8+jm2c37jhTlusVWZe1Kd8D8hZf+NFP82MKs0i/79goc7aYDrrwGOu56n
	 oMdde0sKUfguwfrKw5kjxEcCgZSPGX+BuX20UHDwLpHDU7zWHaJUS9SHDERfxcQq7i/D/
	 8AHKY6g+lDPZahOEwbIEzyEJqKzAsuyoluRrMJ9Bt9+KtqKJhxOq+ousvwxQoCpNGb3rY
	 +Ay9zFBOk/zNQ4F/aoAaHTs1LB6HGV5ni2R6NKiFCIS6du7SC+8UYThgGb32JLSE/kmOo
	 xrK0gXuXOwoE6jfOdsEHV9N7t+NVBr4GOGdDamer73pJkz18lIYUBCtyikYXHo38Pmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6dTBPB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EEF606A31F;
	Sun,  6 Dec 2026 19:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6dTBPB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40781F0092B;
	Sun,  6 Dec 2026 19:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585533;
	bh=EA7eEcoxgI7V8ZLUkSgazW8/EHXP1Yw9xtZuLk2pWOM=;
	h=From:To:Cc:Subject:Date;
	b=K6dTBPB3UJQWYybDVQRaUq3kssh35a1YTnpRfcKuQbN74CPs3k6KzPG9wFKTyRA7k
	 XEH0/jg2vjG5tTqTFmZ+NHJ+LXN8+h+mDbJDkuXT4kyWzObzBG+nu2zRVv/uXuZp0Q
	 bEeGLaOpC4k9jntHd3gcp0rvidA/UXqs+ZSA3Omm2Y2iCsW6FIraPa+cwxiUeur2bh
	 j5MbeOLrRFjjsoIQsXNTHlCDJg1f2NzPGIXwt+PuN+ePPCSGhleT0EVyj7D1yupgr9
	 TfaMgj0vpNfVbDc5rLk06HdUUEjNb4uAlKkygD5981GHv1R6w7JA891CHCO0Axw8Bw
	 HI/XoiLco6zOQ==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org,
	bhelgaas@google.com,
	kwilczynski@kernel.org,
	alex@shazbot.org,
	xinmengs@nvidia.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev
Cc: driver-core@lists.linux.dev,
	linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: pci: let drivers opt in to driver_override
Date: Sun,  6 Dec 2026 20:31:03 +0100
Message-ID: <20261206193147.618146-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.

Commit 9472d33e3998 ("driver core: Disable driver overriding by
default") introduced the support_driver_override flag for drivers to opt
in to matching through driver_override.

Upcoming VFIO drivers such as nova-vgpu will need this support to bind
PCI devices through driver_override.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/pci.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 3fa6831fe34d..d2b1dbd578fb 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -104,6 +104,7 @@ unsafe fn register(
             (*pdrv.get()).probe = Some(Self::probe_callback);
             (*pdrv.get()).remove = Some(Self::remove_callback);
             (*pdrv.get()).id_table = T::ID_TABLE.as_ptr();
+            (*pdrv.get()).driver.support_driver_override = T::SUPPORT_DRIVER_OVERRIDE;
             (*pdrv.get()).driver_managed_dma = T::DRIVER_MANAGED_DMA.is_some();
             if T::HAS_ERROR_DETECTED || T::HAS_RESET_PREPARE || T::HAS_RESET_DONE {
                 (*pdrv.get()).err_handler = &Self::ERROR_HANDLERS;
@@ -502,6 +503,14 @@ pub trait Driver {
     /// The table of device ids supported by the driver.
     const ID_TABLE: IdTable<Self::IdInfo>;
 
+    /// Allow matching this driver through the `driver_override` sysfs attribute.
+    ///
+    /// An override can select this driver even if no static or dynamic ID matches the device.
+    /// In that case, [`Self::probe`] receives `None` for `id_info`.
+    ///
+    /// Drivers should only enable this when strictly necessary, for example for VFIO drivers.
+    const SUPPORT_DRIVER_OVERRIDE: bool = false;
+
     /// Set if the driver manages DMA ownership of its devices by itself, instead of using the
     /// default DMA domain. Construct with [`DriverManagedDma::new`].
     const DRIVER_MANAGED_DMA: Option<DriverManagedDma<Self>> = None;

base-commit: d2178d2b1be55d8cbb8f0acb1db8e69fdf437d84
-- 
2.56.1

