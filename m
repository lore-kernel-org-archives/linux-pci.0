Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371652;
	b=QWsy/uYnmxQKT8YGT7pDof1h8t9RqlJfe16EoYl8RCXJpPlOPTcNLJw8rJ3vdPmgV8mg
	 8GoTimd12OUWvaHYeeqWbRORlx0CQaZziBefjlZ6GeSPItjKbTBjqZsoPMUwgdof3fpoQ
	 W3m4t7v98GwKzzKPwR7UAksGEZB0HjLh0ywyCYoYp5OlivLY6dHiy51mfuvzu8LJh35nO
	 QWr2vhZZecKQ9su+bO9m9w25JTkJPdLabn1PwMoSh73T3CYYnseC/eVUF8OIQV1Wc80s1
	 GsDNcYfazdqqe0AmGm5mIkHTxncsMQVuyss+96QTSOsIwNHCDB0c1S8k8QJEnBI7LgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	b=sGLqVsatznEYRqCGcb0rIvzmH3A9tswgenWZWwm+WaGWiFnAHA0aKsaTDkqEa5pN2njp
	 0PMFvl8pvrXPrX9NEPvciCSVCda0LY+1sKEx7TviZwAmc1YBWhA5IQFRGkZaqvjJ/z+tr
	 bMUXRdjqJeVEmli4XjDLMvUUPFB8HB7JMgEoZTAJs8z7gVU7XEz6UHoxl+lPmADXMRti2
	 PR4FIzxGvluZRXghLgsAHY0l/Lx/aymBIEFsR2dJY332e2Q1Ui8ZNlneUXPSUjr4MY/41
	 weNTm52XzpWqxSG2I1s8dSjOzN1XzsJmRoCKVEQ5NNcsy2O7/mMO0CFdtrYM1ItB7XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A16606A338
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A16606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71f0c240aeeso249099eaf.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=UIKS+5zed2CMqhKxdKAP+LZBM8LnrWjzgms3e1JtY4jkojSAFzfQpxLUetrQXN6A6S
         nii3/qu33rR9cEakCN41X+khPCijVXgw1N/rUt7QZynqblneuP+p9Xudj+/tZOKNWQQ5
         ll0WrbPRzBk2TQKPtQftfsywklc084EWmAZHlvmZSf9o8IMq0ZwfzIa8yf2FHwk3xRsA
         TR/gFtgWC6srg6LIVQ6hl9JFdUtBspwOprlraMncBITKNJNJu6DWCW22PRoVhJ/abFUq
         cSgcCMAeVJhKloVYg7PvH3WmbkhKTpQOD/qdEiiVvTGmV635JK5pdmbgz4XKm6wDUYia
         H47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=cLBUNhmc4Cra96T1GmXhHZsQqKU+cOAT2r+H6Sdkhu8cyqGePnC9s5UnZNs7/GghHq
         1/QwvL6bhViGKLQPD4x1kRf3QGRg6NFNXxrl+axU5L+kNYJrDzqPIGbV7IsFtXaT1DDF
         FT9B52jYbE6GS3HFYxA7UUZi0X/nMMUHW045eV7Wm/7aMVwDkDl1ru7+KzvWJ3BoW7xG
         lRfF5Z+d4Nf20sk01cRjzhQ4PcnNLdqRJjVzOsnj10T8i1Ga0fQxaiQuwxZG3JCqHVfj
         VkGnelQzCSArnYte2H5QWRd1S3LmGTRqldSn62GFQceYFhPd4ERHmub7z3m4WE9laXU6
         jB2w==
X-Forwarded-Encrypted: i=1; AL+hErE/5lwLxATrAis+PHcFwrP6Q4yOuS2BRykRSN1b5Ms6q64mbLwbpygtIERdyiINPJHi/lL1MK43S6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uErxQ9VIVFf0c9lDRTt/Wk6Vm7LeMGMh0LE9UjiSHn6hoIQzr+T
	XburAE18gNV1784qJcV+TpSZ2Y9CxUOufoLcS1GTUi3kwdlBQGpFb6GSg7+x0Z5sv3VbbEPryzD
	/p9Xr82WJUYb8mA==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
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
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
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

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

