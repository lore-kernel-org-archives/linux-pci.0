Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394545;
	b=jxGF0RXCx9nrK7Fmg72bWSW5OXOm20cx3Bq58in1EYL2o4x+GKTJ3Yr/hme4ZDLkTIay
	 eKY8aJi2pvAkpxuXMfmLoO4DeEjYERn1qV8716DZRjLvmUHhtFYNTwfrZK8u3Qn3iqm8j
	 opgz9bwPM0rrnhXHCBbhCmdMroPp2pkI9Xwo3KNxaeveM10VrLp6M3iCfK8pnf2oL2RrO
	 tEWt2eT7IxZpxOFP+N2/5YeyMme/b+lTDMoaycIOln9juL6DH3vdYB86/7XKDVJT/I/S+
	 h3F2fgqv+hfBH923bgIX6x7gF8yStWg+FRdFm3PfP/G1li6KNC06WD3qtgeqWJek/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KvotpkWveQnpq/U5jKLiTEIiUKTNAny4wECORvhq7Tg=;
	b=uXdA9ewHl7RuM+9iyHVXylstQ5sN1Hf8fH1VaDTLHxYeIUOxGo6LvaETXJSgj33mGCfF
	 oO1VSlTUmpPfC745IFq/3iMGTQ4GxsgZxzLXg/Mzn4ZVMDV8iPbbFvQwymbx7jG21/AEw
	 FSe73su87xc57nzJSXCnWbbuJPCy5D6399Lzo+ZHVhI4A1zJ7Q16qGvUUQzuPjDB3kbig
	 ZhCVZjP9fkTxqwHocRnzXr4FqHdUL5Y5ua+XXN+m+1d8DXTpNt94GyT75qXVdWhFQ7RF+
	 mmnvXgBAewsDiUlbex22PhVwHKYU061G5g6CTX8yOSGPK/AcehutwoFP3bakY2IDDQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7Gv61JL;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C75F606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 04:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C75F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7Gv61JL
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7206decfbf9so214490eaf.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 20:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797394544; x=1797999344; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvotpkWveQnpq/U5jKLiTEIiUKTNAny4wECORvhq7Tg=;
        b=C7Gv61JLOejOYiRv9vyJ3hh4lOGJVroqatF2sY5/4MharKmCnEyhzLoecTCE5x92U1
         G1k0QDaz7TKhSUBy0mk9g4nU6c6dToCfu5bv3L1NppsSn8neZKusmFplZAb9g7TmmpcN
         6Tvmnzblx83d8V6jBY4HPmkcZf6TFQ+d8/W8sqM1IhtyYvlS4TEEnBuKs1gdUD0ePtZ2
         P1iirfhH+IXnb6GGJh0pQQ+Y/AuYYr2npzMtvxQg2Zdlr9SSXMydiRQ/pixC7zQRag+/
         u6o/WeXM1Ukuq6BxPGA8Pb/U9Fwyf+qaJWYIU7+8kzz4oY3oNZLdrpxp4dwCPaS3eW7+
         z+RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394544; x=1797999344;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvotpkWveQnpq/U5jKLiTEIiUKTNAny4wECORvhq7Tg=;
        b=TulVwvz8H/fqk1zfTL+4fMLD3BrPthFPxtxo8qDyNqS1tkwNBIGePbpTaxDsWvN0JE
         VeyaB+SY7zKIpBywZZzzb9A2eErosyMN6e/foiIeQBhKMR6uordAxOSKQgtiO/X8/07y
         sSDZtWp4tJjt2aF3YFmTU8tagXDiCvK/p/0mt1VlQS/KbFpMDu6UO08a2LzaIP+hbF03
         WftT5NIGT6nXOq4CS9/D4vftyQplv2fKf1BrH6glxXmCEhlBWH/uIewODlO3Ajm84eYe
         lrCMIi57iYcsTWzNiUN/o5cLy4azl4exanpYgNVKnCHrCs/w26HEZAO/3IDbRPtjFoa5
         D+kw==
X-Forwarded-Encrypted: i=1; AL+hErEBdoPA2CJ4uQmJSlZXL4Au3qGQgV7OaRd44Z44fdg8oTK22gnFgSjDFOUq69sZsiKu+UaQowswS1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKdNstl50O8NMHvwWGf9I0Uf8v0XEFkBk6cIohdRPS66Tj4KHh
	gKKtXZdOxXQoeNKekovLh0FHIl+woyM9kj3DuZB9VUkBTHos1HQxOdW7B801QFlrYv0X9rC36tR
	HGZkUJSr3cL6dexwZ3S5Tn4aUy3jmeoNdvA==
X-Received: from ilbea10-n1.prod.google.com ([2002:a05:6e02:450a:10b0:53c:2d10:3af1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:d809:0:b0:719:1803:3132 with SMTP id 006d021491bc7-71ff25f25d9mr676003eaf.36.1797394543962;
 Tue, 15 Dec 2026 20:15:43 -0800 (PST)
Date: Wed, 16 Dec 2026 04:15:43 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <20261216041542.1073392-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/EDR: Don't read integer value of a non-integer _DSM result
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

acpi_enable_dpc() logs a firmware bug when the Enable DPC _DSM does not
return an Integer, but then still reads obj->integer.value.  For other
object types that reads an unrelated union member and may log a second,
misleading error.

Check the value only if the object is an Integer.

Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/edr.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/pci/pcie/edr.c b/drivers/pci/pcie/edr.c
index e86298dbbcff..38d2d9c260dd 100644
--- a/drivers/pci/pcie/edr.c
+++ b/drivers/pci/pcie/edr.c
@@ -54,9 +54,7 @@ static int acpi_enable_dpc(struct pci_dev *pdev)
 	if (obj->type != ACPI_TYPE_INTEGER) {
 		pci_err(pdev, FW_BUG "Enable DPC _DSM returned non integer\n");
 		status = -EIO;
-	}
-
-	if (obj->integer.value != 1) {
+	} else if (obj->integer.value != 1) {
 		pci_err(pdev, "Enable DPC _DSM failed to enable DPC\n");
 		status = -EIO;
 	}

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
