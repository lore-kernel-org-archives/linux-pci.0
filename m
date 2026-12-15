Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371663;
	b=sER9oUFYjLS5JfZKYa1EJncKvYAKTliXE6/CP8aIJ6LEtcUMdScJU0e0X3G0KmLrCMIM
	 04nCzKF1kFdSHwPn0mbx5p4P7KbWbuTxAEVcz9lMxU5GAWr+l97eEQD06h+F3ptlS8J3a
	 BU55GYtN5bigNTZ/UKDBVnuKhmL+eD4vXMsW/Aaz8u+0Wf+EoxjebuYq2+VjLPxQDmlbH
	 KC3FiiS/UiIkK3Tr82uSnv5Wr7RijDzq0XnxDumCIaxys6a/sy4kplM5y3dgHdkZdDWIk
	 UZbH1IyISqr5mZPV4lFq73wZBYiUtghlVNYQJnmMcqfkWaCVbFZvbfKjIRhkmHs5g+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
	b=cJtOD1gvxOxsstpVeABImT5jm8g21uBwWGfJC4UEKF5gB78fMqIGYcuipLA6enbliGQ0
	 Xy6heRAbKvvL18DW2804U0vfdphmFUdS7YtrvsNwqtLJbovVspd/PDU3g2nrLvuUHjfqS
	 +k1YB5YkEWjtakdHlvCM2nkPHVxwt3SoGiN/A6QenMXml6Z8vJpWKuXYZCUy2beCDGuC6
	 dGC0hpYiWCVkOql+MsIki/GLEGpt9N4wqkeG3MOSr1k55O1HICY9wB+EVbsgHrsTAVVFV
	 KYPEh+CMFs18s63irh8AHtGYXGkue6XsmQdQ8ftK+AwIYwJlg+9d0n09z1Z9qB6RHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YK3ue2wd;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77D960A260E
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77D960A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YK3ue2wd
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57fc242db57so787680b6e.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371662; x=1797976462; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
        b=YK3ue2wdkJPZ0wWStCZa1xmMQ9cyuotuND4/afI4lpfKwkEXxCb82xAAWdz/URd+Mr
         LU7txHzYM1FeQTi1MUT4qeo6N8vxtFva3QPEc8jOVnIelQjae1pbWidXTR+7EYJfQIRG
         CAgz87d10p6+5i8C/LigdxU5XDJZyZL7B6pNKhJI29PAYaJrHAS4vozgaw55gFETIX6+
         g71L9seAUMQm5hBucqFJB6YUPsM36XfULYQykGGgSalw7OLn96muB4AjThs1u0GoqMb8
         H8WsET9/48zEsXnieahpT6CvI/Hj5CYlnWgcvF1oPxSOx8Z/tUXAoaEzlIabYbC/9ZPk
         JRzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371662; x=1797976462;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
        b=tErDPM6BrmvQPjmiBrlsuAdaFLArVfsvydgWc8FLEbOC99swYmhkmI+dXKl1sGB4k9
         A8O7NxCzYnRocGs1T96ccbUEWGwMHF2dRvirOCdXGq5R49Fg/9Jnstg5LD+Akf0/DXbh
         nj7hy3USeAYpw0QlId+KbbTTANhHcJLFthk/gQ+OtJpId+Ksi8mTJ18sHy8/8jbaBp5D
         DsVZTCGkGL/l9VWuqVtVjsZjFM+t1klv/gO3ES2n0/yc6PE2kBSDR/nbw4QTD1uvhfE3
         nN7cdg6Zn2TGs3hfKKDrMNwMgfvCh9fUmrMyGmdD2YxgxuqirkBtpBNZ1cc6jvEd/q5t
         zA2A==
X-Forwarded-Encrypted: i=1; AL+hErFY6drlbLrtDvvGg/Upw50P/i3cfdvBadax/N9Iw6s7zRMpz6PZasVHf2ZGa0iL+ltce6qmgIFZYdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkAPsqiu4AWKw/OEOHooe+0Hl1Y99O2iswkSbPx8xmDHWdzjb4
	nVk3/dh3/26BHs4+6DGAROFwVPvswcXyqoJnAf8sVFyidOpQsB9w07Fx5lSz8wPepZ1sS5NAsVa
	bPSeNp5NZC4/O5A==
X-Received: from iow1.prod.google.com ([2002:a05:6602:6881:b0:9c4:b80b:7605])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-71f6797d23amr398001eaf.36.1797371661710;
 Tue, 15 Dec 2026 13:54:21 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:57 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-12-dmatlack@google.com>
Subject: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save and restore the AER mask, severity, capability and root command
registers through the per-device saved config store instead of a private
pci_cap_saved_state buffer.

Describe the registers in aer_saved_regs[] and drive the reservation, save,
and restore loops from it. Previously the three had to be kept in the same
order by hand, and pci_aer_init() encoded the register count as a bare 4 or
5.

Reserve the registers in pci_reserve_aer_state(), called from
pci_aer_init(). pci_aer_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/aer.c | 71 +++++++++++++++++++++---------------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 8708ca3257bb..3d088a3ca215 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -352,54 +352,62 @@ int pci_aer_clear_status(struct pci_dev *dev)
 	return pci_aer_raw_clear_status(dev);
 }
 
+/*
+ * AER registers saved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
+ * only implemented by Root Ports and Root Complex Event Collectors (PCIe
+ * r6.0, sec 7.8.4.9) and so must come last.
+ */
+static const u16 aer_saved_regs[] = {
+	PCI_ERR_UNCOR_MASK,
+	PCI_ERR_UNCOR_SEVER,
+	PCI_ERR_COR_MASK,
+	PCI_ERR_CAP,
+	PCI_ERR_ROOT_COMMAND,
+};
+
+static unsigned int aer_nr_saved_regs(struct pci_dev *dev)
+{
+	if (pcie_cap_has_rtctl(dev))
+		return ARRAY_SIZE(aer_saved_regs);
+
+	return ARRAY_SIZE(aer_saved_regs) - 1;
+}
+
 void pci_save_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_save_dword(dev, aer + aer_saved_regs[i]);
 }
 
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_restore_dword(dev, aer + aer_saved_regs[i]);
+}
 
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+static void pci_reserve_aer_state(struct pci_dev *dev)
+{
+	unsigned int i;
+
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_reserve(dev, dev->aer_cap + aer_saved_regs[i],
+					 sizeof(u32));
 }
 
 void pci_aer_init(struct pci_dev *dev)
 {
-	int n;
-
 	dev->aer_cap = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ERR);
 	if (!dev->aer_cap)
 		return;
@@ -415,14 +423,7 @@ void pci_aer_init(struct pci_dev *dev)
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 
-	/*
-	 * We save/restore PCI_ERR_UNCOR_MASK, PCI_ERR_UNCOR_SEVER,
-	 * PCI_ERR_COR_MASK, and PCI_ERR_CAP.  Root and Root Complex Event
-	 * Collectors also implement PCI_ERR_ROOT_COMMAND (PCIe r6.0, sec
-	 * 7.8.4.9).
-	 */
-	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	pci_reserve_aer_state(dev);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
-- 
2.98.0.rc1.299.g237ac43ce3-goog

