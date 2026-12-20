Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788497;
	b=BsCErXtC4Kx38K80kinNRz8gGTXN9yMCG/mwCW9vpUJkvwSfJcvYrlc0yqu3OkhEj5uV
	 vJo9AsX7JYOGfEOfVq4LJjt8dSF7PQyq3EwrJ0lFY5a/cCFBa57TvmtNK07UVjuaLZav6
	 VThc6MLKphqU2r/6tJ74QaF9hX13ttS0gjzGn9ykzjRxYaPbQ3VAPFWhc/L0dspqWDQ2l
	 qP/LPnKlPQUmqQRpOtxiinQPVmGhp7bP/u+ipt2XW2MpnZo0Fn9zKFlzedvkHARoYLVCA
	 37tMq/2dANtgoHKMUdltIo7FcurFzoEUE9ULT/+0QCG3tJiW2M/m3RMAxZhA1tQsKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hUXb+BasgaautHwVtRvdBDdNfrxX/3TPoWAr0TndR68=;
	b=D7RADKtH4h9uCUfKZNUrYNvOiQ1te0aOXiTK6x7NoUjFY6F/4ojw4XCNNNz63vm/CUxi
	 CpcH80GffAFWuOmdAGOffZ+BYOC89elk4J2YIc6hpBgU4GGjc64h1PkhrWFGXHf9oDxNZ
	 QAmQzXv1Jg/m7t4X1Car9QSxaL8W9xlysKXl9i5Yw7GxhPVkTGWeCWP2z7sfsr07tWJ4m
	 GWH5sBlPLERjNaCqoY9FNuNt7xqDx8C8xqD01AY+RVxvKCv2cNaVXetCalCdMdZLfaJ5i
	 WITYyDFiDMkpMKfWEfZl8E4au53A6669a7gP5vrTs//LqRzeX6dAKLBiWauq6XYxMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ChH7/AYN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0725C606A31A;
	Sun, 20 Dec 2026 17:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChH7/AYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB1D1F000D9;
	Sun, 20 Dec 2026 17:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788496;
	bh=hUXb+BasgaautHwVtRvdBDdNfrxX/3TPoWAr0TndR68=;
	h=From:To:Cc:Subject:Date;
	b=ChH7/AYN/gMY/FsM/w9DtqyM4Ur6ErAUAW0yWtldiYtpIWvjLYspryOhT2wgMeQtP
	 8XEzAxRVLjtF6+56UubzxMXLzb7fnAUCDldXFzGVZ+cJD0NDPzajDe0LUWAbE5Nf7Y
	 KXJ3/REjVgKsfWEg9UgVmhA3cEjDIeaN1e3PfPDmfVY1YokxNczB1Jki+6A/1GEijo
	 YNVxOyZVqz2Wjqlf4Frx6DlX1NYUb6MbZGD1qEo7xgRW0KmRd7jZfdHp58yj2C48zq
	 qdrlCsw+Nz4QyFIISP6YyFEeUQIoHBvveUq77U3gkDrN6LTUSOKk9Q0HZZcfMGLH3m
	 WBuky1gn/bAjw==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org,
	bhelgaas@google.com,
	kwilczynski@kernel.org,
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
Cc: linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: pci: restore the adapter's remove callback
Date: Sun, 20 Dec 2026 18:41:30 +0100
Message-ID: <20261220174130.1567383-1-dakr@kernel.org>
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

Removing pci::Driver::unbind() also accidentally removed the code added
by commit 5120ea00f3f7 ("rust: pci: drop driver data before remove
returns").

Restore the adapter's remove callback to obtain and drop the driver's
device private data early.

Fixes: 9e6b9ff01bf6 ("rust: pci: remove the unbind() callback")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/pci.rs | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index f6ac2d8c0309..95d8b1178a5e 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -102,6 +102,7 @@ unsafe fn register(
         unsafe {
             (*pdrv.get()).name = name.as_char_ptr();
             (*pdrv.get()).probe = Some(Self::probe_callback);
+            (*pdrv.get()).remove = Some(Self::remove_callback);
             (*pdrv.get()).id_table = T::ID_TABLE.as_ptr();
             (*pdrv.get()).driver.support_driver_override = T::SUPPORT_DRIVER_OVERRIDE;
             (*pdrv.get()).driver_managed_dma = T::DRIVER_MANAGED_DMA.is_some();
@@ -153,6 +154,29 @@ extern "C" fn probe_callback(
         })
     }
 
+    extern "C" fn remove_callback(pdev: *mut bindings::pci_dev) {
+        // SAFETY: The PCI bus only ever calls the remove callback with a valid pointer to a
+        // `struct pci_dev`.
+        //
+        // INVARIANT: `pdev` is valid for the duration of `remove_callback()`.
+        let pdev = unsafe { &*pdev.cast::<Device<device::CoreInternal<'_>>>() };
+
+        // SAFETY: `remove_callback` is only ever called after a successful call to
+        // `probe_callback`, hence it's guaranteed that `Device::set_drvdata()` has been called
+        // and stored a `Pin<KBox<T::Data<'_>>>`.
+        let data = unsafe { pdev.as_ref().drvdata_obtain::<T::Data<'_>>() };
+
+        // Drop the private data here, ahead of `driver::Registration::post_unbind_callback()`,
+        // which would otherwise drop it after `pci_device_remove()` returns. `drvdata_obtain()`
+        // has cleared the driver data pointer, so that callback finds nothing left to drop.
+        //
+        // This is a special case for VFIO-PCI: `vfio_pci_core_unregister_device()` must be
+        // called from `pci_device_remove()`. In general, private data must not rely on being
+        // dropped from the bus remove callback; any point after the driver's remove callback and
+        // before `devres_release_all()` in `device_unbind_cleanup()` is sufficient.
+        drop(data);
+    }
+
     extern "C" fn reset_prepare_callback(pdev: *mut bindings::pci_dev) {
         // SAFETY: The PCI core only ever calls the reset_prepare callback with a valid pointer to
         // a `struct pci_dev`, while holding the device lock.

base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
-- 
2.56.1

