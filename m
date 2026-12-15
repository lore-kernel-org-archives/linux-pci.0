Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371654;
	b=kFRqnsge0Bxsr7aOgZF1MdM8xVWaAqmipQSODwu1TZrN7V9il7Dzu1/+wjUmvUFfHxvR
	 +B7veZNXuYnK3vLX4vD+ODb7gL1i1FK7SC9O3KYKfd/EEQLGeghbBDhLuyuq4xbe55qgL
	 Ey0l0v+Y+azq7aCMUKzeq9uwFnb5jDejetH1lWzPkiOFJJbE20PJXkly8iUs4mxtLW8PY
	 Nh7ldom5aY1HjWMZQnw5s0E/LhgHfM4/kxlgf+AEVYyjGW1Ft35HYa9KS/EAYU2wxK0KG
	 qfGxs659PxK5RZKVFuP0W2mFDAWOC2S+YS7ELS4yfQTejOjA0AUCR1STGNnJVidzPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
	b=J30n4o+TbOREzd2efCGe6leK9mq9EQPGTyr/+UqyDSoLV1JFKCpD6Suw9vkQZtv4J7/I
	 ++k71m030mBlGdtQtuJ+nwdOeUwVrcsDDwIicG3d5dLFx9YUnEZeSmtyyZAsTYl6awX26
	 AsZdKFhFiy19sjDlnSrYflFZQl4+KzOGdLnWELns8HS6msvm5wgJMrweV7AC6ZU00bYRk
	 9P8dyofgIjqFoOcJHADAiAoGjRq1ocWWdZZyJZa21JG976dO4hO3nTVYSBBvgp4GnU73B
	 jKbrPWqgQWf4bbVPfl47KlK43PoD4YyW4jV4T91OqS9EtAWNf7ogXHzflwafkQYRFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogqubgtY;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08F6606A697
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08F6606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ogqubgtY
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8649a867ecdso1413007a34.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371653; x=1797976453; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=ogqubgtYadb4lkWA1enm7PNfV84gYXcpMYnFYTofTd4LekaW/pruFTDjG84A4UPk0X
         Bo3iUCWisKLGu6NrcW4DAupHgi6VvQ2nSqyoKdRiLnyLlDekDQucoVxaD/61q0/JOJQb
         MYLrMjyqv87RGIT6LFQkePa2lUUlc15GUhk3DZl0Hrwtccqx6T4/d1UiiDUa7T/yAuWF
         zJIYKw0iUMJT0ye9SfCBR3ovuF6unNMUU8fWeUv1csLMFCX+aJYIQb9A3l9swBSfHmBr
         1fdx7nBY6KlxMBS7SPadVkQmIguEBTwVltZNqMoI8nm3/nfFmzJ4J2+qaIvsuXR2PJby
         bV9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371653; x=1797976453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=eGUrKQBvs5yehoPRVAWjAUmqt9wTFGTyMvAXYePPcxjRdKmxnmhY6hvR/397h/k2bA
         nd0YQErN3UPipY4VAICHD/r5T4HuwxgWgTO5dVn55+Fuxfakeo77t2c92GXT5KgzwRJZ
         cahLYShvlJgHiAIhX9xYGcx6An48o8LVajDA3j0qGDUmVZhEJzTKMpAdieeMmxmpjRrr
         my/o/MWTdgsEASJbynf3uyO2Kc+/uVbH8XumCJF9h1NaqSYxynfi8L6Xn/TToBiKnyls
         BNGPhIbg8z7Sa5pIwGGeUq0BoY8oOUgBrPipQ/U3Rc0gxtlCTypnoiNkMTn7vgwPq9/V
         Pclg==
X-Forwarded-Encrypted: i=1; AL+hErHlIoVEKGd5S+wz5P2wFy4bNXUFKyw4Iiv4LH1CL+ipIvY+IZeQlpW3LJG+dhOKFJaxC98f8QOuSdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/UWvyApeZc7pn4Jth/6dO1t1MLdntwW/cWI7BLXVT+6RydrTr
	cDC47Cf9BEOgm3lo9nmof6IxPu4X0JhxUPMlNfQBO53IwB/0jkQhdqKWT+FP6ZIwlCZPWdCs6p2
	DIbYNbeu+YNjW/A==
X-Received: from ilax3.prod.google.com ([2002:a92:d303:0:b0:552:f0ad:7d64])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81c9:b0:71a:fb4b:a99b with SMTP id 006d021491bc7-71ff0434898mr86984eaf.45.1797371652564;
 Tue, 15 Dec 2026 13:54:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:49 +0000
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
Message-ID: <20261215215406.985352-4-dmatlack@google.com>
Subject: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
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

Read the configuration space header saved by the PCI core with
pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
instead of reading pci_dev.saved_config_space[] directly.

The PCI core is changing how it stores a device's saved configuration
space, and saved_config_space[] is going away.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
index 95e288327e45..db133cbde761 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
@@ -2947,13 +2947,13 @@ static ssize_t smu_v13_0_6_get_gpu_metrics(struct smu_context *smu, void **table
 
 static void smu_v13_0_6_restore_pci_config(struct smu_context *smu)
 {
-	struct amdgpu_device *adev = smu->adev;
+	struct pci_dev *pdev = smu->adev->pdev;
 	int i;
 
 	for (i = 0; i < 16; i++)
-		pci_write_config_dword(adev->pdev, i * 4,
-				       adev->pdev->saved_config_space[i]);
-	pci_restore_msi_state(adev->pdev);
+		pci_write_config_dword(pdev, i * 4,
+				       pci_saved_config_get_dword(pdev, i * 4));
+	pci_restore_msi_state(pdev);
 }
 
 static int smu_v13_0_6_mode2_reset(struct smu_context *smu)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

