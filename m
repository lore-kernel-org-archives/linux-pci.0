Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531522;
	b=Cn/4Y0zFeGIaXkt4LGNDFlI05wPLhd/kxMxClAVmGCtTyrih2dqiYhikHSpzRbW+M0i0
	 Zgm7LnHhSI5zm3+37M69Im3Qoe8GgFMdYomKXgQJOZIlGse8Ue9ayI+O1ZoizupEuZIWb
	 KyQLNCowF8uk6+NDmiqP6ltBbpHAnnMiaDO7/myIMn60F66KojPRk7evh2ts4rP/+dD8V
	 ht3VJew0BfcyQhiw5PBjXeC5QiQoSzFUpW7UnlKILBMn3IMxdlqQ/n0/aCWWh3w8LuKdc
	 16VBIV8WmnTJBY4GGxm7dTF6q7CA4axK2nddSi5hYvsYsKOz3uPivZgKlLOBGYf7cmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RvSjC6joZyeVMaCK3Jjm92fWjuT1HDhkMm94EmSsU3k=;
	b=owNS3q1FEoSth0YlFH8qyK+V1L0ZWPew/+9ZKRfTjN/OZHP4CG3hR8r0YjPeaRCGPOh6
	 n9gQ8HSJzxgvNo/0gbUsmWh61IiIvC/SOo9HglKQjuBOnQP/bdyxFrEx8WGcTCDAl2RL5
	 rVu5JX3XpvRC3FEX6mttFg87IXsYNfAS/S8o4Pmp4JdRrYc7Mm15Hpc8R9Gtf2HcS3jal
	 SB7woOWjfiQoPBpCXHC40GFMnZSy0Vvzbz7THcIcP5ibPTD+OW0abCYGXFgTL48/a2UQh
	 hxjQmZaPDAbCcQtB5ltmzgverXDtFqUVZ2POY2Q9aEsqo+V7M0a/0AqDRTHf6B2ucyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jeDwd8IF;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493B1606A32E
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 18:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jeDwd8IF
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso991198a91.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531521; x=1798136321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RvSjC6joZyeVMaCK3Jjm92fWjuT1HDhkMm94EmSsU3k=;
        b=jeDwd8IFLnTystonm/BBY9lPskgpcrwhUK6LJGr+wmuy3MQ8nFdcHpF2B1MUj9AgO/
         SmSGovmEz943/i/N9LMs4mtSc93DY/S4Z8cGo/+Prv5zA1jOMLShsWhOCuqwSkVACdB9
         Jw5DOdT1XpRfjTOwwrkaxbFrejyW3Bc3F+qs8lmH36STOoC9TyNvavqhm2Sj7N4ypOU/
         pF9QbcnuxHpIDRKgbHLfkjpbE6qZ6KAZ9tWTVIUlt4ZF2IC7e9mVUvOx3y6aeeOleGKI
         JId9r3zVJHTLVm744G4udJiZu8qSpIIHqZ0KNhzTDe0DZK8CMnntCq7HPwWrFnxKXb6+
         UQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531521; x=1798136321;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvSjC6joZyeVMaCK3Jjm92fWjuT1HDhkMm94EmSsU3k=;
        b=sYD6++mqnVJY4mMypmb7oHdfNpCkKt6jQM9qb1Rwo+kP1Jt0L6LCfhsyW9SUfpD8LX
         0q2a6vzr8KhrATuj0KLPsAsE10JIU0UUEezfQyT5UVPplNnIqfqN5jmKSMhu/S6FXcih
         SF33nKWz6/0M62UgON+YCNIGNq4TSGSKncL1PFNOQodYOa0tKxkwfm3Js0rFtO1j/2+B
         jMttCCUunk+/trRcMSJ/0kyBIqQLJYhjNiU8FM2er6Edn7q09r82a0r5cDlY1N61nR8w
         8Iv9nt+8Rhg92r2tGqsX7gr+TN3NdDSKEmesCwYkXrFJbSTm9B7kMohQKMhXevD8B1KL
         t/FA==
X-Forwarded-Encrypted: i=1; AL+hErFdcNU27LtPAxuY4WUC0fr42e5NKZfwgTdFyoA0F6eRHpGXMF2ZDWsBuwTupisjy3C1ZNMe3fV3Cf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGijMmMkStxe7wUdb7LO2gLyAuEJhY9eaL73EYHBcxAT/xMdUJx
	DZ4bFzbIIV3lcJ9oiK3wqdR40XsceklAiTaAHlctTQ2ZoinnHCiVnI5jT4GhlwMJNmAgE+UzaOp
	vaGVVUYYfC3NRV9hJiKfxUWZev6mweOipnA==
X-Received: from pjzg21.prod.google.com ([2002:a17:90a:e595:b0:3b4:51c7:396f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:ec83:b0:3b5:175:5aa8 with SMTP id 98e67ed59e1d1-3b9701fa1dbmr2194796a91.11.1797531521344;
 Thu, 17 Dec 2026 10:18:41 -0800 (PST)
Date: Thu, 17 Dec 2026 18:18:40 +0000
In-Reply-To: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217181840.1216631-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/portdrv: Don't clear bus mastering enabled before probe
From: Priyank Rathod <rathodpriyank@google.com>
To: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Brian Norris <briannorris@chromium.org>, Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, 
	venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Lokanadha,

On Thu, 17 Dec 2026 13:04:56 +0530, Lokanadha M R wrote:
> Since commit 834171efeeff ("PCI/portdrv: Allow probing even without
> child services"), pcie_port_device_register() calls pci_clear_master()
> when a port ends up with no services.

Fixing portdrv clearing Bus Master on IRQ failure makes sense, though
snapshotting dev->is_busmaster before pci_set_master() still leaves a
TOCTOU race with a concurrent downstream pci_enable_bridge() (e.g.,
async probe) and misses bridges where hardware PCI_COMMAND_MASTER was
already set before probe.

Deferring pci_set_master() until after pcie_init_service_irqs()
succeeds =E2=80=94 or skipping pci_clear_master() on Type 1 bridges altoget=
her
=E2=80=94 would avoid the race cleanly.

Thanks,
Priyank
