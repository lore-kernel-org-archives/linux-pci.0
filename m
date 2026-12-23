Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003594;
	b=taOWZSfZKkonG8le+isVEl+zm6P38w4wrWgVz9ScM3dsaK3LeBQk+rOMWPs7wiekJiAM
	 udyS09MCiJClhCCLb0x2d1kcMYKYRjs3yIS5bb98iQN7RjF97ou53sPTgidEQlAHMBta2
	 fp9EyRmKEkrsD5Nl90/FyLTZ/GmyA0taNsncdrc2465rbmamzYzXe4uEZCBZUteXFne1q
	 cPbikhvjrQRm4F4RN1hVO0LAnp0oGOxaKL42cicJ9/CDWmpXssSj+cU6yzqfbqiI5gDsE
	 xAGiii4c9xeiuRoIea556L4qJB9PJtJdB3jrpeAweI1/qGrkUzJY47+co6fYY/Ocs8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
	b=pREr83tZPoGTjFKfgzAsyRhWEWdp8KR+WXm6qjiFcRqmB1xnXC9ppdD4bQMyTXLKkQKf
	 UUHde+ULFy+uIxLuzeLJ+CdNSSHMWGTgauLSnqicuFEutwC+MsKrPV6LXls+Ig5qxvUdL
	 5czzGEbgvBGl0oMEPRZid/6YUhklrYmuMvQ6mGvVi7FQ6m/TfjPE/uQPUr6qYGT/jp8i9
	 Ch5GJIMuwbAvRuytd0il3ntPRDgnvq3tEyehhY+QTmtu/PLTZp3wWKWPYZB+bQEEgC9F7
	 m/Jsy1X0OH6JuzIxcv4TlNPvlJFT3RKTd0IKfkhSxQ3oeI3Zph8TOAmSbghE8fT+/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ikwx+ro0;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9F5606A338
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 05:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9F5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ikwx+ro0
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f24a1c6694so1400182b3a.3
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003593; x=1798608393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=Ikwx+ro06FSwagMeksy+9Fg0H9iPWmLkbh4vmiXVAZEOtcOHNWUZnhYy1Y+tbnH8Na
         2qk0j5a2FxThuii6zmrzs62D6oYOQDnGKLr/+iX6xcT1amCIod7up9cdwMgHPw8NhUW2
         X4OTPsKQLTeNXDFDlmH4PsFy4gpdL/M62Po9qA/ZYyNu+ACRPElxp2fdv43ZAs2LERaQ
         bg3QYvEfoxEJUwfUaG5i9wVX231vm/YgxziUbkS1+uCovoL3NAJV/UDQ2E2eL8zlBtVI
         E8CmNxTNKc/9wSgA8wYQnDoYNlGdby7s2vuJH4TS6LS626GMSoEPXjreVSl6n6HAtFEd
         ZfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003593; x=1798608393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=Eosunetdrxu2U6RmPx8PmlYLAfr5xYkCX+8nkLHz68mIFnjNW9Q84PBnr4gXPNrvdr
         v8/lxFae/0QXDHJDhnQAR3ByT+3MOAp2yhus7u4lEBvFX5dJc46A5yRvKYTt3+K6TB8v
         fEIQYetv4Mq2QSjLAKGofMo1qj0VS4/kvaZ/dtmeVUX1uKy0v0uZ3vQsswfPgrsw/D4J
         Qj0IMTg9GGZIJexa8sL0Y2OduRZvZVp+B01WsO/EE+mngwZ6TAh68Y4qZcbjakQ9naeS
         Z3MoIoDtjF0VQCk1S32Q6w8jCT3F+y/3bMt9o/oAEuYrX1GQzwNuNkd3mUpYGFIf1vQO
         lUDA==
X-Forwarded-Encrypted: i=1; AL+hErHEW1Hbb5I1j6iEKHhYJ4lSkD4CE63sPER7e6zNiFcBN3sw4exy11OCPJ8rtwltfMmXknm1e960VoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRbHuKgDv7Hfmtk9kCtjRwCgAjA2ogEyv0UCcBAkvNxj5n+Tjt
	Bl88MJc1Q2YK7LN3cXWWoXlJDEG0saSMWu8G/rufv9GJ8Uo2a9sEKJX7QxHhkv1mkBUXux9cXlF
	qmWrARABDGgndfKFQS+C/+wTjX15hF3RPjQ==
X-Received: from pfbfn23.prod.google.com ([2002:a05:6a00:2fd7:b0:8a0:70d8:a2ef])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:801a:b0:8e0:b496:640e with SMTP id d2e1a72fcca58-8f274da37d3mr3827560b3a.15.1798003593335;
 Tue, 22 Dec 2026 21:26:33 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:29 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <2a6b98fae91758d2166071076eda8975b45a4f0d.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 1/7] PCI: Stop extended capability scan on error response
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe device is inaccessible and returns 0xffffffff with
PCIBIOS_SUCCESSFUL, PCI_FIND_NEXT_EXT_CAP() extracts next-offset 0xffc
and re-reads it for all 480 iterations of __ttl. If each read stalls
until Completion Timeout, this causes soft lockups and RCU stalls
(holding pci_lock with interrupts disabled per access when
!CONFIG_PCI_LOCKLESS_CONFIG).

Break out of PCI_FIND_NEXT_EXT_CAP() on PCI_POSSIBLE_ERROR(__header),
matching PCI_FIND_NEXT_CAP() and pci_cfg_space_size_ext().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..9336730dee91 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -215,7 +215,7 @@ int pcie_capability_user_read_dword(struct pci_dev *dev, int pos, u32 *val);
 		if (__ret != PCIBIOS_SUCCESSFUL)			\
 			break;						\
 									\
-		if (__header == 0)					\
+		if (__header == 0 || PCI_POSSIBLE_ERROR(__header))	\
 			break;						\
 									\
 		if (PCI_EXT_CAP_ID(__header) == (cap) && __pos != start) {\
-- 
2.98.0.rc2.307.g244b56dba8-goog

