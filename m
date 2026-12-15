Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371666;
	b=ly/7uqGSnEgH/xm53hptdxbmHLD/5UuIVVR8PEsnsOd8ZpbQEDcecKCFQp4i8TRg9Gbv
	 WNXFOMQ12isd6mu6S93sW20SqCiF4VIa208z6ibVsextyJ798ConcGcQULCz49OVVEY2l
	 MateTJgu5I6QQPGNdMaXTjpCqRoxee9UdGoL556vJVV8NSaEX88HOwHZvZHZ/vqBsRU8R
	 OTqwFoGOoBMx6ZQGMT3VrFBXWHF1TRVu3mpTAas2UMCeAXSgoQD9h04pDiMXRkjCPcqcl
	 BWPa3e3g2R83D7KT36Djq1gb5G5WWqbkrVSYh7J6FLfVoLMI1sVw8FkvCjSAVYw0aJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
	b=GWeV7QzUKRPAHZMJcQjgsmGsu1YZp1HZudW1vhKOjvA5Q04PZ/3pgGnHHnW4PGcDJY3k
	 kGqP53QRII66vSAUcnJjYoxqhrK4KSX4wfqbip9XmRKe+R31C0aVaQrcrb2cNbTHUwq77
	 2JXo0kchhZO4yYErwJ2kUxD7Z9gdrBsTTCGu04DrmDQlbDYllOpdR8IpviBD3w7dCld9E
	 dYlsoey4106wILkp9gl6AkBhBjS6qbjI7vLeiYTD0bR+Nxsvw1QpO42+PRvKUquGCvM5b
	 yKL4ohrev3m968E1GpLLBcURm2MxSO8Cf2vPiRnNvULTULIM4i9GIENUTd7/uoXnPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="C01i0zE/";
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F168D60A261E
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F168D60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C01i0zE/
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4c89a0f0972so647192fac.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371665; x=1797976465; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=C01i0zE/aVfDR+5UDVEv4oObx8WW/Z6MHVaI5gApvHYr0yUdprQ8dWM6OFo7NjyIrt
         kVdCYWE6cKu/UoWteAQWctSzMliH219uc2PCGfUY513SoTUHvLi689uMbzftv8BQ09fK
         cTIUcbdRsQ9cvCMMsLhQ9+vuP2TRaxuhPx4OwATx92Hdur9jUVCNvDwGXgyYZV4chqQ4
         /U2NNUgbqmKHfh+vNzQLw84joI8D1ycv71IsrcX9xOYv+2Hjgs8EaoRQG70Rp0PvZxgQ
         zmb4GO/mWLhufYD1bQkKrLNDpT5OfYvw6hhZFdC818OSXj9tuq1Q3nDDfP6NOk8rCUju
         hdIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371665; x=1797976465;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=PhC1RzEZ02HpapYwiqJCGZBT4e2uVLW4BvuSJXqfJ6jqjN/GFibv2YX3veJnPut9+i
         bT0Slwiorlhvxy8L/ORFh+Js9b8C1zvJL4mba8B7lvSmuvbxJ8Sj5yOqjjjCgU74rkhM
         GNpYwwycn5lVzADq0iTRuEGYdJfDItTzX6U0EUZOYDt6ZJkRtxXWcALyQ/Y9J4fi+78L
         +hgZ5TD/wMdLVXBh+hidWr9c54dOmI6Ewdu10mEeRS/uZZ+FOgM2tQNmsNg69C9LLBIh
         +sGomqD+zN5/0d3pfPEpLPj8KkIhCGD69d0Pr1RXnVfoTH6Pk6xLZ4ACnT/UqSySNY5R
         p2Hg==
X-Forwarded-Encrypted: i=1; AL+hErH5pbgIY6D3tltlti2JlupSn/UN/ufnNbBOOEpgB57ixhFa97po7wCbEJWX5NefxfhJiPLWfXItR6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyJtIG1cHjOt0S0Z8Y46dq8spZPKVV32pASwLyIwIcDX32Vpxz
	lK17P1Yn8DG83X06UJ9JaQvEm04VteU9Y59n9fqMI9eUhmFFQQoiWqtPQna4gHi/TfP8MjWrJaY
	JGJ8PFg/US8j8Pg==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:99b:b0:71b:87ac:6eda with SMTP id 006d021491bc7-71ff7513317mr62196eaf.73.1797371664861;
 Tue, 15 Dec 2026 13:54:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:00 +0000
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
Message-ID: <20261215215406.985352-15-dmatlack@google.com>
Subject: [PATCH v3 14/20] PCI/DPC: Save DPC state in the saved config store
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

Save and restore the DPC Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

DPC Control is now saved whenever the OS has DPC control, i.e. the host
bridge has native_dpc set, rather than only after the DPC service binds
to the port. Reserve the register in pci_reserve_dpc_state(), called
from pci_dpc_init(), only if native_dpc is set, and save and restore it
only if it was reserved.

PCI Firmware r3.3, Table 4-6, bit 7 says the OS must not modify DPC
unless firmware granted it control of DPC. Until now, DPC Control was
only saved once the DPC service bound to the port, since dpc_probe()
allocated the save buffer. The store has to be complete before device
setup finishes, so check the grant itself instead. native_dpc is final
before any device below the host bridge is enumerated.

Key the save and restore paths off dev->dpc_cap rather than
pci_is_pcie(). The old code relied on the save buffer existing only when
the capability did, and the store has no per-capability entry to check.

Signed-off-by: David Matlack <dmatlack@google.com>
---
This patch should be applied after commit b7e91bf93854 ("PCI/portdrv:
Bind DPC service based on host_bridge->native_dpc") in the PCI tree's
aer branch. Without that commit, the DPC service can also bind on ports
where the OS owns AER but not DPC. DPC Control is not saved on those
ports, so DPC is left disabled after the port is reset, e.g. during
error recovery.

 drivers/pci/pcie/dpc.c | 42 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 2b779bd1d861..1cf683ef813d 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -45,34 +45,20 @@ static const char * const rp_pio_error_string[] = {
 
 void pci_save_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_read_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, cap);
+	pci_saved_config_save_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 void pci_restore_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
-		return;
-
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_write_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, *cap);
+	pci_saved_config_restore_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 static DECLARE_WAIT_QUEUE_HEAD(dpc_completed_waitqueue);
@@ -400,6 +386,19 @@ static irqreturn_t dpc_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void pci_reserve_dpc_state(struct pci_dev *pdev)
+{
+	/*
+	 * The OS may only modify DPC Control if firmware granted it control of
+	 * DPC (PCI Firmware r3.3, Table 4-6), so only save and restore it then.
+	 */
+	if (!pci_find_host_bridge(pdev->bus)->native_dpc)
+		return;
+
+	pci_saved_config_reserve(pdev, pdev->dpc_cap + PCI_EXP_DPC_CTL,
+				 sizeof(u16));
+}
+
 void pci_dpc_init(struct pci_dev *pdev)
 {
 	u16 cap;
@@ -408,6 +407,8 @@ void pci_dpc_init(struct pci_dev *pdev)
 	if (!pdev->dpc_cap)
 		return;
 
+	pci_reserve_dpc_state(pdev);
+
 	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
 	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
 		return;
@@ -499,7 +500,6 @@ static int dpc_probe(struct pcie_device *dev)
 		 FLAG(cap, PCI_EXP_DPC_CAP_SW_TRIGGER), pdev->dpc_rp_log_size,
 		 FLAG(cap, PCI_EXP_DPC_CAP_DL_ACTIVE));
 
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_DPC, sizeof(u16));
 	return status;
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

