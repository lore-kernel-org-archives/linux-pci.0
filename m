Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550054;
	b=LNyMtH+Ent1R0xdZukEFavPAqam4zRhT1+3G2VCq1UrcSu0nHaoXCRV8Ai0XbTUpguhi
	 tPhlEKmmL3+dy0wzmrmHlR1EX3MRpwxJWN37B0Xl/+8aFvuoyOkeSnFHOp/B/pdzAzQzJ
	 x6EYIQduASxMVB61oegP1LggLRMrZZ5v5AjoGdoO7bUaDfYU3j5JMSrSnJLMozsVtXWDL
	 WMr6oEr4WpEqp5mVnwyyRRCZ3GTg5qgWYSvhmKAAr2RVeZejpxc+3IMRYIbRoDPJWBqY9
	 vRw9vUvoK8MBdz+SspqDLYDbnIR689+7BgxImDRYzN6/glFfshRUUkZXd6fz3j63wSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QR9inJ3lURUmGsNijWhAMCRl2uPzJnhByxdmLyNwDkE=;
	b=jAEvJIdR+5DXLeT7qtMdQezspG+O3/2LFSRKKtyUKRf7DOLzLSlLxTq7AJgi/Aoqr0jW
	 M1x2Ahvo9XOIlA1llG6mQQs/c99Dz2+ynFsNfir1OQtTZm5WrqToQ54WfapWbe9UiQOP6
	 EJx5r+mwnSaxURNFeTl4OJv2L0FV+MvuFlhtEEcGbu4sR56kLEETxjFOmPOkiNh1hdHds
	 56JACX+v3IUfUF9DeTCY6HHDIbM+O/bk9iUfFOINU1z3NsAotRV2sVTMl6s2r7vKYSEi0
	 FAZpWPabuM0E2IEyWV4u3fuEBJa4edmyNpQg9fGYQ1Qo81qIkTUPzNBKgQLREb3AH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhP9gt5n;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333F6606A31F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 09:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhP9gt5n
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1634525a91.1
        for <linux-pci@vger.kernel.org>; Sun, 06 Dec 2026 01:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796550053; x=1797154853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR9inJ3lURUmGsNijWhAMCRl2uPzJnhByxdmLyNwDkE=;
        b=fhP9gt5n8jnrMrcf09DNHPqauKI3XYGLYVbGKfhgV+7FDc9wfM22uRc/kxmYNpAgF4
         PXNqObYK5kWCObEdrKXL3gmV2r2B+Hvx7Jod1KWKzCreX6PsXqYrPm/g3th+0Ge+L1jW
         gy+723Q6+HtoxH6oKrXbayeZ4Sk0leb5EdQI834oK3tppYbK54jZMbPsNAOzwFchG3Lz
         /1iDQMrpoJU4MHqYScDaV5w7tNnjv2rrZwP53Mlyqe8RJFW6Zo56ij5FUG0dbkylkrbz
         xmaHfe9PuGjN5QsFQnLNi2p64l3httVUjlOGFR7LZ4sZ7YYFSamvPaHRfhKQxAQYnkaT
         Mgdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796550053; x=1797154853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR9inJ3lURUmGsNijWhAMCRl2uPzJnhByxdmLyNwDkE=;
        b=UtLPgKp4eFb5u/xEqXKdO5fK2wVT0gaf5WgkAH1fPDEcePhlVyBt4NYOIJ3ANItM92
         S6i+YM6oHz71Thv1Tuoun8DK9rvoF2CKLJECQMIhDRpSBiqt6bffYU396YBNev4r0lup
         R4kNG5IGaGQeEXlOst6VgdFJNPEghYcBIMJ3d8A89rraZDU6TaKOkMILReK0h53byd9+
         8TWkIcDs3rz/t9/UsLBiOYUEqQQj4LdsM7Wd4wbkQEciJZIBf0NCp0i1Ds8HmCb6hoq0
         D7ryM3RDG6GMT79kItX9GxFVXPBUdjE8ame53MMhhiA3IYPvTzKfOSP2PzoFicQPSROV
         YiMQ==
X-Forwarded-Encrypted: i=1; AL+hErFIpXyt3G8B1Oys3NiQZsd9j6M+1PnIAhRISwwo9uSQLUyxnW/CzLhQfNfiAMIqG4g7ENSqEM06LKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZOwXovX+dMFP5ZAtN1I9nK9p8ZsxiLIN/5hx+GLqfjwYtk4sW
	EISFegC64HBeb2pOpcZiX/Yvje5sP9syHkIKVvXq6wZv7hzciGv5Lumx
X-Gm-Gg: AZFdTZfhgMvjG60bY1Nsh4h68OuM8ez8LvnndOZwgS/87Ai7B+1jPKzZHXf3Wc6rxYr
	KoOasOugH8lqsZd1HiVJkA5DTp2iuEhtK2FjA5jEEt3SDyySyCap1HQdh8NJXiva2Rk0TJDuZ6R
	9r+D2nvInIGYpclg9fMsyHkeWDC6LLwNsBqzMM7FkP/wbs+871LiwYAwUKwOAYgJa45mDnYX74Z
	bKZ+6qqK0TIQ7JxUri55yQ0d53q7ekgVwbD2iky9iJv6Od1ecplHoD28K//gDR/dscJ0wgGXSuJ
	PRqSFimtQA7y0keIgL5ImCb049VHHVYQhuZOJlyOvVV+TEptBobaAaHJsTCBG9sTFyVBRrphEZD
	xGhnIMN/2kgZcGzg4El2s7nAm4/1CpF/K7pH28aKyRsQj3z5/phrjnbnEwx7Gyyp0JPOMsEIAys
	xVH6PEmFa3Q0qNx0gWa3PNRRzR8RtzDqG8vAt4c8Pgc6qjj5HtTC7JmtAUKB8IS7d514AzD4gFv
	dqA3S0GGCj1+hrP1ODZtRXRxhzV0T1u6t76W68q6DkgIMWIQ/NXDXSxh+jnpAYzYImBvYoY6nMC
	V3zzRp4QBBrEGgzab5idSBmeglMS4i04NZQ5i/3PdFpSrEIO9W4GbiabP3ICJw0vVAIW1mzjjhX
	/p5tDWbim02njZfPtYFZGG4XmEkrycDEGcK3hXpJbmICjGmxE3jahi74GUrbH5GvkTw2jb07+Qc
	L+rQ==
X-Received: by 2002:a17:90b:4acf:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b5e053b0c7mr7912246a91.5.1796550053540;
        Sun, 06 Dec 2026 01:40:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm18102513a91.3.2026.12.06.01.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:40:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 2/3] PCI: Export pci_reset_secondary_bus()
Date: Sun,  6 Dec 2026 01:40:32 -0800
Message-ID: <20261206094043.971494-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206094043.971494-1-rosenp@gmail.com>
References: <20261206094043.971494-1-rosenp@gmail.com>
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

A host bridge's reset_root_port() callback may only need a reset other
than the in-band hot reset for some of its Root Ports, and fall back to
pci_reset_secondary_bus() for the others. pci-mvebu, the next user, can
be built as a module, so export the function.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 66ed89142a65..99b1ded27e83 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5093,6 +5093,7 @@ void pci_reset_secondary_bus(struct pci_dev *dev)
 	ctrl &= ~PCI_BRIDGE_CTL_BUS_RESET;
 	pci_write_config_word(dev, PCI_BRIDGE_CONTROL, ctrl);
 }
+EXPORT_SYMBOL_GPL(pci_reset_secondary_bus);
 
 void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 {
-- 
2.56.1

