Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914747;
	b=q/jqgUmLogcgSkcO1kInHXRlYqbwzjM/AgKewbxplRLiH3GEU6urX06AaZMEvQGRHZX4
	 dyRr3lkT1/DE5fQZpltNJquqE8h+otLLK2sxO3msTQQR5NO0a2icI41ydkjRS6ZBxS7S3
	 o8X+5TKOSjNmownp1XzAbiQUoNjZjxnPoh10v63VAW25W06DTkUNVqGJ3cgYqgpJ3fXkj
	 4b70Kiy6gWc5QyCP3DR9SE5D7+qgISM8+4v0VZ7kxaetcx6fh/Yks7RDod8JgJw+5oftj
	 N8YY36FFA+HYffWRvqZQbmXB2OTRHoBPXz+lJVTVB0iCOABnSwVrBadVDiQd97jo6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
	b=hjbGD6H+tnZ7R8ZEnoi9yDI+Q/qM+HIDXDXG/sS77q9Y2cmwxDyZB0CMYMUij2xg81Up
	 qnDte4YmLuLJxYq5rpOD/4wK2gGaJADX28YWRUyemChf1knWXowcon+GAauu82jNDwgsz
	 nIlg7u5aGng++IMQaw7dfJegGRYKMcWgQ0IAweV6w/BJV2/udNowISOdhX97kgeGH0F4k
	 /NZduJDA9+9AMe+Oawjq8y2PR26jVF4Ikj3yIuV21cfjE5b2Kr2inK9zekmcwVyDdLFIZ
	 ye7/iD1tjZakEhILpNM2SoATx131w3/VBOZne1JHAlv6BwUSwVDNNnMrWGhYgz5iQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HWbpNg1k;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6506606A338
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6506606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HWbpNg1k
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso3886645ad.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914746; x=1798519546; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=HWbpNg1kQjShXYDY74VBgUUvNMfQ3Icm5B2gFHmrvMLSd0ounxarsZQwZCM6xzeI3I
         mqBLD13oc39Li2LCY9e9Kb2b/zjvT70mx1nxxCNYUsDqphlUJ+I+RmL4Ec9j4+uLMdMy
         53fjXwnS3d4HrhRpTaX94536xlZ8345W5c0JctjEFuiOjLjPAtcARkjyEdZdLYpaX9kB
         74lsKpjGiaPvfR1ZHm5YFw35+UoEwsf1ROSp5fE7uLZnOEvsw0RnOqxWnGIYKG9OX037
         DXsgOifQgnhgeokAErNuAd4WUq5Wt0MCk0tZLyF6USrMLqCehnGoxN0sPQCrt95inBvg
         M5Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914746; x=1798519546;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=tLoTDRsFw/2sXz2njGpF+Awt/cmaFoAEHv6uwmQ7DSWyQHvIAprfjoqBQVvuadoMzf
         92CclPYmns04H59uvNxLmNIQtp8k7fAMBzN7VZjqEVo9uJZFuLpF9EbL/+LSBzi/KKiP
         uJ/TZ0JICsrzNFLm6rgWQ6lqPwBxIp09Y7Clkr1uIEClwHF9q4diZ5IZTm9YEaRHxmlI
         3ubj56+qH0IlPEq+HQ86bL2OpgXzRlDOTlBv8aP/06G/MgPweBjzGYMJmq5eZ0XRFdGG
         g0+pCZc08ndnJDkwuVyj7FrW1KBz15ZOfHumaj6o1drLHDh9Z/pce/evDonXFDH1QcOA
         xtrg==
X-Forwarded-Encrypted: i=1; AL+hErFs+opjyN+Pk1nYB5L1p7AK/nb70nVSbcdcX0o+hV+GysmnSlFgOcT1BmHRsqVnN7Hv+MLVEX4VCx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+eNUM0W//JQ+oH550Yo0yVol5Fm/Lzk1ptZHHOcvaY6mI5JlK
	hBpNxyjCG0vrfHU6LlcNv38+3oIoJSslfao48F8kYcy1gUwAonNOYbs0U0l85BO35eHnsO9/y6A
	Gz5hg8IPZW6K2IIjRn0JnhLfdkMLR7i3bIA==
X-Received: from pgaa6-n1.prod.google.com ([2002:a05:6a02:6486:10b0:ce1:7176:7623])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8201:b0:426:78c4:ca61 with SMTP id adf61e73a8af0-430de2ef0e0mr919392637.83.1797914745875;
 Mon, 21 Dec 2026 20:45:45 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:42 +0000
In-Reply-To: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <c752ab402ae59a0e5c6016a0d2981a1b726baad0.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 1/6] PCI: Stop extended capability scan on error response
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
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

