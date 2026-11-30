Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025094;
	b=gfHfrRVceww8dO6hxsdli1JW1N93p1RqvTSrzw1thMMdD44C/qbr/qYhpF2qk+PHSN8i
	 zSZ5bkv3V8uoU9aLs5B6zfxMWtUcyWbUBLo5K+7ivKgFt/oKJWqOY0VAOb1MuJ4xcve0K
	 zcRr1f5NbV4bwbGW+1DBpgnY8WapJDWf6A+vEeC99mc/fxIQEjMxo+AUBIRtXaeXQOpPR
	 1wPDmJlsjhLCEOaL/5Z455+6KXvPff/0S6LRwt+HLl0lVJahH+UC6AnUD3q51ZH/+WHLF
	 nL4bKc2Lv4cMWuEYCPi77k9WlG3mMBUghcMcRRorAMbOn0ZDPUXl2RrsqTOWH8aIMUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025094;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=R5Vn148d/Mb9jE9n8R4T3Pe7kfDwq796nqrHApcclPI=;
	b=pBtet965GLA0OyeObVw/BsHs3FXkOQUfm/LgeyKVjGXe/BlrduYYWANcNSo9BDt58OdL
	 So0XmfsmL/vswR78y24DoqvMKXoC7RHOhslV7GjiRXpZmu5D5Rtq4OX3TyFLKHKvDz34+
	 8V1enI4zV6NXcVH3lcGIvkMSXRBBg5qgo7ibbsWrVncuZTgOhNm6YEQmYyFRlntubdDX+
	 Ad8AjhcNWp6if3tCjR6NdiFKbG/Frv10geUaV0it533ad0CJZkhCM6UKxiwgkN32FcRZ4
	 SekHd/cnLeD8pAdi7y/gRJnMusDw5nxOtckUBcdFoNGqlR0QsT8X8FmRxJCn+MR0Aew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=ViwBNqVf;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517BC606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 07:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517BC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=ViwBNqVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796025051;
	bh=R5Vn148d/Mb9jE9n8R4T3Pe7kfDwq796nqrHApcclPI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=ViwBNqVfZLHD79R95F/VHGfmd9r7kAkEdMClDnWeWwcPVqwWzuou4t7Kj1WJlgOAK
	 6Mm535spiQSyg3K//Ee5uSWR7oTf7ZS+etCfwhHvFeMEfAaaDDYOK0FUtbTlRgRprx
	 5w7H6QgceB+PH4gSyud/qiC3p536LMaOLsk1e6aI=
X-QQ-mid: esmtpgz11t1796025045tfcfbe04f
X-QQ-Originating-IP: Q0Ug/ZjhEl+q3d7YyN1k53J0ojYx9Vl4EG0GU//7lBE=
Received: from PEN202512010004 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 15:50:43 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 11545008497084623909
EX-QQ-RecipientCnt: 15
From: raoxu <raoxu@uniontech.com>
To: bhelgaas@google.com
Cc: luiz.von.dentz@intel.com,
	tglx@kernel.org,
	pmenzel@molgen.mpg.de,
	wangruikang@iscas.ac.cn,
	pengpeng@iscas.ac.cn,
	ligongwei@kylinos.cn,
	maciej.fijalkowski@intel.com,
	halves@igalia.com,
	18255117159@163.com,
	xiangzao@linux.alibaba.com,
	vidyas@nvidia.com,
	lihaoxiang@isrc.iscas.ac.cn,
	linux-pci@vger.kernel.org,
	raoxu@uniontech.com
Subject: [PATCH v2] PCI/MSI: Retry a mismatched MSI-X message once during restore
Date: Mon, 30 Nov 2026 15:50:42 +0800
Message-ID: <86A15F7DC608A2E9+20261130075042.726555-1-raoxu@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NTA/F5hzAX/xY3sh5f4svkaBy3pv6Vz87i4zddpsj5pE1k6adSzGYa4J
	5mY9l0q6NllrtXUstlPOWsNTqzCKgS+ltYqiIH3XfqpJ0coNCm/TEHOJwUsUYoC8poPXLzk
	DgXzOwv33Yo7YekD32JoaIxlMNvizDVAS79k1BJL7ebYJhrSExeVGotxDlKmaYe3uNmO9Tu
	+lsiBMeabz56gaWTQO4i6dfozUlXfizjLdbp3u2fR43r3fN0Sps/6lo9fl31nzwdXBESLji
	kDfOSf/2kk2u70TvAW5Vta+CJpvSzvIHqQ1D0asc9ym5/8t0LBsrWV8Jh/X2mYaotPo4R/4
	6Ue3WJsfGsxAomnB5VjhYQOsfFGnTjDLChP8F5TFpIoVuXQD9BOQl/U3QQuMnZPDGlLSCGm
	lDkw+s9gx0At0ULll3DPXv9ypVbWYPS2B1xl9SD66UfNt4ir/G6b5qB/AZKlSHwhnhbUlgo
	24aKqqUlZAjK9YXme7VFRa15GJQhzy4EcO0JmTmiDxqVzlMxWyK7tHSOGc9IsR/b/niouct
	msIGYlqeT1OF+xcsTa657DAGmxQ0tZsO+4kQ6FZE2gGxyvteELDljWBnJaKhCcYTtq+RyUp
	L27BdNudu3FdslffermKj0En1m4ju2UWeXTb4BkNOFQLGJiHMZn/OkNWRpdQueJqsCWOU8l
	mtra53/QeRzfNDSnStpasBd5qb//n/gqyOFA19BSNZGAax6HrswC20HnzuSHbCvi7bkxueU
	YeO5E27RKorVnF18fvN6fDurE1l2KfYXepmuozGPZ686rlUhj8ahiXduFhxzH/6qHd9ZxsR
	Q7E9ATZlWwY6ijzRAYW4J2zp1PkfrGnM8rQRVzRw+OqhqufnDiawbslkAPwZJfEVrnszSln
	HqWoj8DwFIOuwsolDt4/As8Ur0W19FC2F1VrsNhuHvypGg+JzGbn5IM9GvePa9K2jAoNu95
	zSgoxJzor0fpn6a611A60uXgkzeza0QSK4VojxU0IUrxtghKY5FpBjsSbxeeDr8UEFulKgm
	r6KreVJLyHgS84LOeSfr0VZgEGjpyEjb87SeXTn88enmHZl9IY2sIZSid30295cHr+sx8RD
	g==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: Xu Rao <raoxu@uniontech.com>

Repeated S3 cycles on an Inspur CE720F2 with a Phytium D3000 CPU
leave its Renesas xHCI controller (0000:04:00.0, 1912:0014) without
working interrupts. The keyboard and mouse stop responding, and
newly attached USB devices cannot be used. Manually resetting the
controller restores operation.

The failure was reproduced on UOS 6.6.0-arm64-desktop, revision
d7bafad345e0, build #5.

The affected kernel already includes commit 231c7a57d193
("PCI/MSI: Enable memory decoding before restoring MSI-X messages").
However, inconsistent MSI-X message readbacks still occur after the
messages have been restored.

Read back each non-virtual MSI-X message after restoring it when the
device is in D0 and its PCI channel is online. If the message differs
from the cached value, retry the write once before restoring vector
control. Skip the readback when the PCI channel is offline, consistent
with the existing MSI-X programming paths.

In an earlier diagnostic run of 500 S3 cycles, nine initial MSI-X
message readbacks differed from the cached values. All nine matched
after one additional write. Subsequent testing of the single-retry
approach completed 1000 S3 cycles without reproducing the failure.

Signed-off-by: Xu Rao <raoxu@uniontech.com>
---
Changes in v2:
- Use pci_channel_offline() instead of pci_dev_is_disconnected() to
  avoid MSI-X table reads while the PCI channel is frozen or permanently
  failed, as pointed out by Sashiko AI review.
- Keep the single-retry mechanism unchanged and update the test results
  to 1000 successful S3 cycles on the affected platform.

v1: https://lore.kernel.org/all/4EDB2ADA2CFC5963+20261126064901.1798104-1-raoxu@uniontech.com/
Review: https://lore.kernel.org/all/sashiko-outbox-234935@kernel.org/

 drivers/pci/msi/msi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
index 8a0133a6a28632261c2f5efd399efddddd011eab..f7d6dec60ce7ab038a5b6abe6eb751b34b5beaad 100644
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -871,6 +871,7 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int
 void __pci_restore_msix_state(struct pci_dev *dev)
 {
 	struct msi_desc *entry;
+	struct msi_msg actual;
 	bool write_msg;
 	u16 cmd;
 
@@ -896,6 +897,15 @@ void __pci_restore_msix_state(struct pci_dev *dev)
 		msi_for_each_desc(entry, &dev->dev, MSI_DESC_ALL) {
 			if (write_msg)
 				__pci_write_msi_msg(entry, &entry->msg);
+			if (write_msg && dev->current_state == PCI_D0 &&
+			    !pci_channel_offline(dev) &&
+			    !entry->pci.msi_attrib.is_virtual) {
+				__pci_read_msi_msg(entry, &actual);
+				if (actual.address_lo != entry->msg.address_lo ||
+				    actual.address_hi != entry->msg.address_hi ||
+				    actual.data != entry->msg.data)
+					__pci_write_msi_msg(entry, &entry->msg);
+			}
 			pci_msix_write_vector_ctrl(entry, entry->pci.msix_ctrl);
 		}
 	}

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.50.1
