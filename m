Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655845;
	b=GSwHhvdJFq6uqeKokKvTGkDB64504uG0wqUlux8guEcq1Cj6vzKMJcaKJk3bMNdxm2LJ
	 5ltFXT+MA8thZkGrnkd5hmmMFmqnCHM4strkNHXHedYK5UREzoYPqa2kEupu2Q6cL4w3y
	 5JYUNQVE3v29FQt/c8NVvjkFozJ91qrcdnAg8wv+q6UTFmzyZ483FYjXfKhBzO88VSH2X
	 jrMI0TdjIA0KRG4V7ANDxSNkHbB5AFDmMqV+xYyYgsQas01Zq/UJfUb78/7errtChnxJw
	 ReeZyz7VNaCxGvEhOF4Q4UbK0nXnVE743ApmeJuNbxaBuWrrbDriaaz9egy5DzFXtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
	b=StMEGteSguT4wv2kyPL0U2IDbOap6WdyspYzgcOj9CY65gWb1ct6fwk/kxLHVOs29Gjj
	 UwOwco9M8y0yvHezwlpoRNGoL8p02bO9Q1WWV3hu8B4jjX4knWyGiS7UKUWpVzIBQtzHv
	 0TJ0KdQihlSK1zz69XPp7A1BZ6XhFSUb8rwImJPxsXN+kaKs6p+IHw5aISJvTDLj/SnfG
	 XoPAPl47MZ6ybJ6CC+g7AYwQoQfKi1PMtSlzdKGPPk9BI0230bEOz/9SPCmwfBvWmA0Iu
	 dB0IRnazZDogjm8SAKPIuwlD+vMn75NIR2xuqKTvcWHFBy+O0b66pcVxGdGbHX7hDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlOXtWlX;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF26606A6B2
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF26606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlOXtWlX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so60950535e9.2
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655844; x=1799260644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
        b=rlOXtWlXTI6zppd3/v0z0VLGd8CqGz199ek+clacLcXMc9hJaRcFjbSw6z3yp98l5R
         zxrHX6sfln9FdGtcrJwtViR3DmwUsqtJ2l77XT7DK6MP5NEXkNqgoUiFUf5OyZEyO1EX
         Dj/5C5kiIl0YvPZCpNPHzbQqBhqCtz+Z8Z4KrrP/gHJSvu1Jo56+Ym6Ja6JaRhUNPsqc
         EAUoYkeuSsTqWr2/aAN+gjjXp5qvnWiohqHClYgGO85A0KYnXTka66DemJFMH6UgmHmE
         nru0uemOO9ViKtoPM2ttN1Y67qOgV2+NTT+mAeRBbfmXYv9b+xCNuMotUzihDWcE/Wkr
         DihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655844; x=1799260644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsDDLd91zsQ0Fv17mpLVrxhQUh5UrMs8D920NPHeP+c=;
        b=V3yEpWahxlM89Yn9xxKbPmRaV56KTxO1KffWxcHDK2OSMtazOkdZ+HqyQCI3pB7mGM
         mRD3cy3fUTCK8vSpj4QavtPqMVC1nB+Bl2cT07NpPVl2eKsBVBSIaUkrQEBbLc/zWeqr
         YfXH3LS0aY72TQZfwQqyH7X1eWMbZ9vx4sBnbcrBjPPM6pVFnoYSLmmzJalq6veNx4RD
         0NSB46XJg5r9k+NG4K7bLltURY6CBlafh66E/66OH2tARGFYiq1ZEydKWJGO3E47etZS
         xB/8Q19bEUZGnQFrV2s2s0aW0kGt/IhVsvkt6sMzjgitmqXjyVXpsPx2TM/CQ5cfZ3vu
         aY8Q==
X-Gm-Message-State: AB4q+uH7S4lAA3PLxuCb3GMzSwrvvgdf4ZA+Kz9P8To3O+u/C4S7b2H4
	HpQK1rJyuvWZMhb3sZUnpjsYF9c5PRLGgYI+CdysqjKBtJhE4nn5tKsS
X-Gm-Gg: AZFdTZcMGyivzW8lCUFdOHW9DGq1xFQw/szwGwRYWgC1Ml8laJ4mt1dLRGG6H4dmm+r
	UjcqxkKfY8ZqADy4VLXSuZtdrCGSb3cy6IQn8Ez6vjsEogE1jLVWILTnA4fTP4Rz/e7lpLtC8ne
	MjXVokPjyitelK/luYRiZoKpIzvo7n3PhvUY4ob/rga4Q7UcfNMaAZeAUUvMnQ+WqRkuygn5rIK
	vrmjBj692Aku6dB+Ux+3BdRlzbVTVmet2mYx6Nhup2nEGbKQ9xOTnJyB7DzgnLKo6NB7TOwyGT7
	IyIj68vYE2qMqyMJbrWtAKosoOs5DXluM5DFOY1UxnlGOs6s05lJbZ9O7PIxdTgSiWiVlDqjtxP
	m40pkxjsFYrX8NjD4lU6JnlKHN1Jt5dl6c4/90N8/whzY8PsJA1do5Ek6byzaYg6i87V5EKvwZd
	dlBhAgz5P54UB3epGMNe+xtbBYODCCCOg6Vb/mNmJtLyVdSP2iUc9H5tUA2G9qHVaqQsbVmGoSH
	p0YDv+CrlYK02hgOvgqRFvqkVwi76v0Hf6aWDf3ntBIAnL5V56K3i8Og+4kQaNMu//mI0dDRsmR
	7ZRCrJDbx4WGc9s4GSdqnMw+A/Enni0oeLou3qWOTMhekrpKkEP/nD9i1S1VNaj5xNNO/Swq7Dc
	l1tCBEPfG0S1D3lnzcyhYcSLQVsBSFRY0gI2Q97RdSkD+4i2wO8SfOzxcLnsU5a90uz3bh/PmA6
	Mvpcr38WxXgHHqYA==
X-Received: by 2002:a05:600c:3b0e:b0:4bf:4458:fe80 with SMTP id 5b1f17b1804b1-4bf445902c7mr41416055e9.26.1798655843800;
        Wed, 30 Dec 2026 10:37:23 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:23 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 4/4] PCI: acpiphp: Hold bridge resumed during resource assignment
Date: Wed, 30 Dec 2026 19:37:04 +0100
Message-ID: <20261230183704.20702-5-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

pci_assign_unassigned_bridge_resources(dev) writes the bridge's
window registers via pci_setup_bridge().  Nothing held dev resumed
across that call: acpiphp_check_bridge() only holds a runtime PM
reference on the enclosing bridge, and pci_scan_bridge_extend()
drops its pm_runtime_put(&dev->dev) without marking the device busy.

For a pcieport bridge with bridge_d3 enabled and no added children
yet below it (e.g. a Thunderbolt switch downstream port enumerated
before the NHI behind it appeared), the runtime PM workqueue could
run pci_pm_runtime_suspend() concurrently: snapshot a torn window
into saved_config_space[], or complete while the config writes are
dropped in D3cold, leaving pci_reenable_device() to power the
device to D0 while it is still RPM_SUSPENDED.

Hold dev resumed with pm_runtime_get_sync(&dev->dev) from right
after pci_scan_bridge() returns until the assignment finishes,
covering pcibios_resource_survey_bus() and the assignment itself,
mirroring pciehp_enable_slot().  All callers already hold
pci_lock_rescan_remove(), and runtime resume does not need that
lock, so this cannot deadlock.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 92da652add1..36e00b211d2 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -526,10 +526,18 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
+			/*
+			 * Keep dev resumed across the survey and assignment
+			 * below: pci_scan_bridge() dropped its PM reference
+			 * without marking dev busy, and bridge_d3 runtime
+			 * suspend must not race the window programming.
+			 */
+			pm_runtime_get_sync(&dev->dev);
 			pcibios_resource_survey_bus(dev->subordinate);
 			/* Assign the bridge itself, not just devices below it. */
 			if (acpiphp_bridge_needs_assignment(dev))
 				pci_assign_unassigned_bridge_resources(dev);
+			pm_runtime_put(&dev->dev);
 		}
 	}
 }
-- 
2.56.1

