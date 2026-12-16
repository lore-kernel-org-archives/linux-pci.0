Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394162;
	b=gi11BRXT8VaYjcfCJOqaNwgUaHeXIL9KPSTwuN9oUqWzgZPLWHgKdWSU7t4KHDb2XIUt
	 9Wmz/d0MMlz2RpaDKWY+o0oDy9QSwavIX+J2Wgujh4PYAb7vDLh+R7WMb1UWwMP4YoR9J
	 7AjiXjvI+2z7zgwtvYXHXZdBEU2+xcB+GaBDsE3NSvY2AqkWaD37lfQOQFRpfblihX5ZA
	 IqNoXf27Psx2myATLGE32EuUYgGJBsAZP7H9zg9mLFGSD+P9r1w1LeLnZYf47aq0O0D1Y
	 TXrGnQcSSE5EnjV1JXhDCrzLSM4dV+oHDexxV3VlpcpPmNewWwJmoddPYySx/FeNCqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=L2VSg9ZYHqr/VrZpFXaUxyzZAlwiZSGF661IElEJJwA=;
	b=H4+6JvYkP/t9pyKWe4/U9mdbd0d9ili8O5JQN01k17WRwC/6fz7fjElUsH1JBpqPKzCQ
	 CFbm0DxGx/rfF1c13H7v+eCcxAhCcwB8IXT93AJKbTTH8aRIG7XZb7FfYajAR9YEMifAy
	 Mslp8eFFMits7Zr6oIeeMtnrqQYrGMJCRX34YcRebBBx8WFQ0urvjEbXNcMphb0bdG6hl
	 FAppcQqOA0ZOxysK8IcTy8R9g9frhm1wuFRw8yM897Bf4iiaPvrtJCSyL3ywtlfSRjQaq
	 YL7LOVeBNfZNwc7KY4wUYtGJCdHjPj9IcDe9uigAwHyOLx7s4jr9eDFJCZsukCPpOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W4B4pzyd;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C5606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 04:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W4B4pzyd
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso8406945ad.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 20:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797394162; x=1797998962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2VSg9ZYHqr/VrZpFXaUxyzZAlwiZSGF661IElEJJwA=;
        b=W4B4pzydTsW2Nza+pNRn80gDTdisuE5zWJ+7NId+Dd4uqFvW/w0qQHZjKTtK07LM7l
         aYAeUw2lNVWAkUX6f1/PbXAJbiq5dE64PR8X+NsZU9ET1iT/6Qy4DY7PjKJDRyj9+rNU
         IGXPe3xCv4B3OD2BO8+n98C0iO/B3Dtc0uAqUi0DBsH1yRLaFPNcSx6t6Uu2upPdazvn
         pg+9p+5OC2LbdrdZLiQnN98n2axd6/vJgwF2zvp4eXDmnPyx7JKYuaPbq+VW69mqAMXp
         v5Ouwenhs4priF1mFeo/A127WE6Qx8bffEMiIHX+4m2cRk5tVsL2TWEyAmnmXwmLsQGE
         LQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394162; x=1797998962;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2VSg9ZYHqr/VrZpFXaUxyzZAlwiZSGF661IElEJJwA=;
        b=ZSTKKMK8uDueTtk622ZRj9695NlJTO0P2D7aX0+QjGPrhueqVZr9VNtm0VWxz0YpCF
         xQPOXqc8OaDcNXM2MY/SaPA/ZPIYRN7jYhWRjIC/2nN/VBMNzcCJem55zkGhh5rgc+FD
         8yuCuceSzsW2D2G4ZtI2sqttpqvwmm5xK785sCpQickd8663f+wEcqIkvLgmXBWEquMI
         0Xmb/lflB4pyPWSOzvcsQg/lGCVOE33rWfcx3q0Ffi9tAyfb6zAFrz551gLJsL6wU5XA
         Y3zhHMbXsSUsBmpWb7DXyNu17IHZMW2uRIqdFuUcP5AEJSUf4MoUHEi/vhPE/97z+IhR
         SdMQ==
X-Forwarded-Encrypted: i=1; AL+hErHOO+KgAv8GoN/XeE4CvV/zB08ctJG0htLggOa4jlEB3cpnoBERK95LdBNz/jrWoqwr6u9Qw+gpJEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeoNE/0zzuCQPgDLUJllx91fYI6PVZhOgdNmI0EWt4rfX2NiP+
	K+MBmPFReANH8SwzdeYO5oirqD8/lo1vj5MfjJn+1J+21ZxHiY2A20Ocfrpbz4aRy2d4OpeoJHS
	Bqswv/vQrmG72Q3ybW6Ll7m1b1e9YYKXbJA==
X-Received: from plbmv11.prod.google.com ([2002:a17:903:b8b:b0:2f1:7725:ea67])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:b58c:b0:2f4:9a77:25ca with SMTP id d9443c01a7336-2f52133f6b5mr7658965ad.56.1797394161401;
 Tue, 15 Dec 2026 20:09:21 -0800 (PST)
Date: Wed, 16 Dec 2026 04:09:21 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <20261216040920.1059964-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/EDR: Don't take all-ones DPC Status for a DPC trigger
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

edr_handle_event() checks DPC Trigger Status of the Port that firmware
located, but a config read returning all ones, e.g. because a Port
above is contained or the Port is gone, has that bit set as well.  EDR
then runs error recovery for a Port it cannot access: dpc_reset_link()
cannot release it, and the devices below are marked permanently failed
even if the containment above is released later.

Treat an all-ones DPC Status like a missing trigger, as dpc_irq()
already does, and report failure to firmware.

Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/edr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/edr.c b/drivers/pci/pcie/edr.c
index e86298dbbcff..e30448361ec6 100644
--- a/drivers/pci/pcie/edr.c
+++ b/drivers/pci/pcie/edr.c
@@ -185,7 +185,8 @@ static void edr_handle_event(acpi_handle handle, u32 event, void *data)
 
 	/* Check if there is a valid DPC trigger */
 	pci_read_config_word(edev, edev->dpc_cap + PCI_EXP_DPC_STATUS, &status);
-	if (!(status & PCI_EXP_DPC_STATUS_TRIGGER)) {
+	if (PCI_POSSIBLE_ERROR(status) ||
+	    !(status & PCI_EXP_DPC_STATUS_TRIGGER)) {
 		pci_err(edev, "Invalid DPC trigger %#010x\n", status);
 		goto send_ost;
 	}

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
