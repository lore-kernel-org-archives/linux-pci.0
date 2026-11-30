Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048483;
	b=Jd3KNzCf05leAzNFJ2/yQcy45/nAWPlg+gKhz2WuxBF9h/aQAubsLBkmr2EYLbDQP6JY
	 vrC6P9RMyv3oVObUzknnlw/xepgSxTY+x8ewaoT3z9KlS5pRek8/BqaHR6Y7d4ui8L+kZ
	 s3LsI2TBFJpht3ax0QdskVQa8F1wXOrjCmpkIQH/eWhRSNTsRvfxvVBFOFI6mBFipUH+T
	 7Ys0fRiQN4F4FQR2NkiIcOTIMaf7g8Epg68TKPypQMtTRhgxrsC0xYbok5liio5dOecYq
	 lA5pliUkgxKaVXVmzH8NCVvJrMk25yXuRwA8y8s0Nu+xESC57e3qFrW5v89uiVFvwzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pTZ+UyxyhVTR9w8WfpKsAWClkMIVsn6xxFl6ZIZ174Y=;
	b=SGDEmWFH9yfmwcgt5APQw2uMSdJr8+2KYNGpyJI0PBcUBJjBsznf66W+pIKtdd59jjvf
	 ka8NdeDlzXofbeuyWzXqvhRq48vglvweadFoYY10NF34Iqhmd8UIaQA8ZyrYWMbY9mWBm
	 vEqqY+SFatqKy4UCtpinuUA0vO0CM1AzMTwozFfWJHTn0L0dIIG9Tgu6HhvLlVF3EE/Cm
	 BeBrjmNu0uvVvs3vIzlyaRZr+eCyEl8fppH3ZfKWbhQe8AJ7wBXMzCNYmspCdLDgEK6/r
	 YBuLYedai3CglfeQkTcqgzfXqxeaiRSe6nuy/uZ+QvDhlsx9vDg6wDel1cII1anc+ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caeBmI+B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D621606A31C;
	Mon, 30 Nov 2026 14:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caeBmI+B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796048482;
	b=ZS3+ZI1rejtqVrgD/KSctIo1fhQN60zCtyV1Q1XGpXbl8PPoR1N2uGwNPHBwrhmC1Onj
	 DJmHgaDdjdYGX0KLMU4vFBdlMjrW4QflMzRrQ0R8giqHZ37wVm3ivKMEAhES+9g9SvTnj
	 NRWtE0c3EyhMqrABtdnOVmHjz4mZbqVg5jDCkeZGZwhJolZ6ASJODc2Vw6H0if0VjmJuN
	 h399Wi30HKW+WgpLq8gUdwr0vhAQNXUNY4QpuH4SO+s5cG+ztSGc8FgNpKegwdh864wra
	 0Symvc2G/62gtDtiYK2wQtwyGJeM4J8hsqkgOM9ru9q7n19AlYU5dO5qUCWEqbVTJhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796048482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pTZ+UyxyhVTR9w8WfpKsAWClkMIVsn6xxFl6ZIZ174Y=;
	b=T3sY9BonjNhUPmfXXyB8Smnu8FNpibqIHOvTjzfLc95+FVivo6z8rsBxa3F9yuiZdeFp
	 vshwowfHmEzv8kJAUsc81pF9rNzL5sooPNRa+rBkaxUFg0iYEyYfqNVYKkKz6+LMGu8ka
	 1EfGMUy2bwHLTWoK6CGzlEOUkjC2R26GMQtae6oFWjjlY7EQhtv6qohjZ8XNSYv6DZ7qc
	 ApU0MOks4Gv3cIAQkJshEkhPtN18g5HwxK6VuqqSghTx6nlPjnoH86uDsuV/M2mQx0xF6
	 KUtjeLHBvgRgKo7rKuuBwPyVv5zZ7oDGQ5g5MtWfjqR+vIQlSbIUFcTXinS02QdiXUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD9B31F00896;
	Mon, 30 Nov 2026 14:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048482;
	bh=pTZ+UyxyhVTR9w8WfpKsAWClkMIVsn6xxFl6ZIZ174Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=caeBmI+Bc+d41podCO8KgcdZSqi9S/c6Y8mITjERu7iuKHvuGH6nEGpy++ik5hhgB
	 de95sRV7Ws4Tqw57u/SwKqWxfOev4fjGCsW+TN0juh4AGxkDQ6j81UC0dFr6YwnVDs
	 SV2/4pI2fGCllJeg7Y1Lu9Vura4pdSFr3LOi5cwOVU758L0G9ytxXonxGbWORSnWPD
	 E5cAE5gknXodcyEjt6Vd8HnWozc36TXNCejMbXS6AgWFz/yDFRICBhBQpRAwHknYJN
	 QdTp03FrP9dz04TkZmTZ60vPQsXJW3j/ONJSYvEYziVD7g7S7NCuIjNDKlJF49o+DB
	 I9bcKMvyw+U+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DEEB4E89F;
	Mon, 30 Nov 2026 14:21:11 +0000 (UTC)
From: Moncef Mechri via B4 Relay <devnull+moncef.mechri.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 11:21:03 -0300
Subject: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNyw6CMBBA0V9pZs2YTisorPwPw4LHFCbKw1YbD
 OHfjcSt27s4d4XAXjhAoVbwHCXINEKhTKKg6auxY5QWCgVGm4zI5DjGgXGZA1k82Vzj4yX+hql
 2OZ+Prm4cQaJg9uxk2d1rmSjoJTwn/943kb71J1r9R4yEhLXOUtYVaWvbSzdUcj800wDltm0fN
 NNNmroAAAA=
X-Change-ID: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Mario Limonciello <mario.limonciello@amd.com>, linux-pci@vger.kernel.org, 
 Moncef Mechri <moncef.mechri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796048469; l=2667;
 i=moncef.mechri@gmail.com; s=20261130; h=from:subject:message-id;
 bh=gCYJGw4E7l3syzKkZ71NC8JBYBdEUiCbbc8dGuhqYT4=;
 b=2JqaftKqnJdPeWNv33Cdyhyb9c2NwgLA+IEYzuxLxXGOOvmBhqPqHQY2rSZUGFTFCIMhFFJDc
 p6gNqvNJTWUDFZgz/Z12zEJVeQOVhk9qei4+RkuXXS+rInokFFIR+lM
X-Developer-Key: i=moncef.mechri@gmail.com; a=ed25519;
 pk=JBiV0QQIDgdWrPavu3mnOMkgdVrKnei/lJ8j9BxANVM=
X-Endpoint-Received: by B4 Relay for moncef.mechri@gmail.com/20261130 with
 auth_id=1692
X-Original-From: Moncef Mechri <moncef.mechri@gmail.com>
Reply-To: moncef.mechri@gmail.com
Content-Transfer-Encoding: 7bit

From: Moncef Mechri <moncef.mechri@gmail.com>

The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
NVMe slot. With an Intel 760p in that slot, honoring the hint selects
simple suspend and puts the controller in D3hot during s2idle. The
CPU package reaches C10, but the PCH SLP_S0 residency counter does
not move. The laptop draws roughly 0.8 W in this state.

Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
These measurements are from a 7390 with BIOS 1.29.0 and an Intel
SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.

The firmware exposes the same StorageD3Enable value for the internal
NVMe endpoint regardless of which SSD is installed. Set
NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND based on the exact Dell system vendor
and product name. This reuses the existing probe check that skips the
ACPI hint.

With this change, the same laptop resumed successfully on Linux 7.3.6.
The PCH spent 556.6 s in S0ix during 596.6 s of timekeeping suspension.

Fixes: df4f9bc4fb9c ("nvme-pci: add support for ACPI StorageD3Enable property")
Suggested-by: Christoph Hellwig <hch@lst.de>
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Codex:gpt-6.2-sol
Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>
---
Changes in v2:
- Match the Dell XPS 13 7390 by DMI, regardless of SSD PCI ID.
- Reuse NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND to skip the firmware hint.
- Add Mario Limonciello and linux-pci to the recipients.
- Link to v1: https://lore.kernel.org/r/20261130-nvme-xps13-7390-quirk-v1-1-b065e0a1033d@gmail.com
---
 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 076603df0..3c1fc555f 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3876,6 +3876,14 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
 	}
 
+	/*
+	 * The Dell XPS 13 7390 advertises StorageD3Enable for its internal
+	 * NVMe slot. Following the hint can prevent S0ix during s2idle.
+	 */
+	if (dmi_match(DMI_SYS_VENDOR, "Dell Inc.") &&
+	    dmi_match(DMI_PRODUCT_NAME, "XPS 13 7390"))
+		return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
+
 	/*
 	 * NVMe SSD drops off the PCIe bus after system idle
 	 * for 10 hours on a Lenovo N60z board.

---
base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
change-id: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1

Best regards,
-- 
Moncef Mechri <moncef.mechri@gmail.com>


