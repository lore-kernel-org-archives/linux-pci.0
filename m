Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128632;
	b=SdtRfVt5/P7jwyEmTTBtpKjIh746uWwmJTY7ljpetPvanPbL5jicIdLmeDpHaoOjtZRC
	 aPE/TCAfDx/s99SSQ8AZOyDjQ0D27Bwx50pNKLPwdGzYeCmiOyBhaMOUDIO0PPWMAXKtf
	 NagbMWkhlg//ahtm8DXb7SL587pYkKF/1E4fzemuiJtETKqBFlHFljSCmKvYqJn0mHW2P
	 qNUhBW2kGaigHGMVRsGdusXEj38D5DIRJc6SSOgCClCH5JgLxjZHxbNlU/6zkxXotAi4j
	 fd49+8gzninULHCiqAm0FoeqU1kYjAaOYFq78a917dtEO4/WJ8N7lzV0B0NO+ian8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128632;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=n6M8YZV7Ei8PUzk/7unRsjpR5wsQrY9EJ49d38xNTrg=;
	b=wV4LWedMzuOaZELKqcw4caO2tnKNInr80bUiwxAQy8uwIX9ra2/OE7qBABnBaJijK3Lo
	 zT0skAPy00MxhpxaBhXi4tsFE6XM5mC2wzgLZ8cm8x4YX/T1RHLE7RTQQEHqiFORfns8M
	 0UhFXDFIk7PHi72SnNBOeawGqfQZxernN8FmxT4HxVxvT9Yhk4oXmdezU0Wg8inZ1+b9W
	 oxa4UCnzmMBc48EOi3Yw5ltiAYC/us/zmIWQLYoCpLtu6+gfn30yWjlKrxe64LeD5UZ+j
	 yFoOtLD4P1ymlTJ0kf4lc8r6pKrktQSQ5euXLKDpKWM6VHPj+TM59tm/08xLJ3DJZbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Iy4HnEKO;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2485D606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2485D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Iy4HnEKO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796128605;
	bh=n6M8YZV7Ei8PUzk/7unRsjpR5wsQrY9EJ49d38xNTrg=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Iy4HnEKOk50zXYuNigu6EPPMlclJQVLkQr83SOeJwW0XdES1UMbpSutPrIxZDw0Ce
	 U0LyogdRp27qQW345XqCZKkxYcXgsDb5Cn8iD0M40O2qUKNs14UTNKvZ9XyrgpuipO
	 VgkeEeKUoEVGzI9i+yv2gpeWYpOI/f9L2ZpZRzMU=
X-QQ-mid: esmtpgz14t1796128589t584dcb6d
X-QQ-Originating-IP: fenMKnJw3FRnOOq3MGa+ynr7NldWW4GRxmu8Oqd1ces=
Received: from PEN202512010004 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 20:36:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 16238197173898781236
EX-QQ-RecipientCnt: 14
From: raoxu <raoxu@uniontech.com>
To: bhelgaas@google.com
Cc: luiz.von.dentz@intel.com,
	tglx@kernel.org,
	wangruikang@iscas.ac.cn,
	pengpeng@iscas.ac.cn,
	ligongwei@kylinos.cn,
	maciej.fijalkowski@intel.com,
	michael.bommarito@gmail.com,
	18255117159@163.com,
	xiangzao@linux.alibaba.com,
	vidyas@nvidia.com,
	lihaoxiang@isrc.iscas.ac.cn,
	linux-pci@vger.kernel.org,
	raoxu@uniontech.com
Subject: [PATCH v3] PCI/MSI: Retry a mismatched MSI-X message once during restore
Date: Tue,  1 Dec 2026 20:36:26 +0800
Message-ID: <3889F27756A28655+20261201123626.1967698-1-raoxu@uniontech.com>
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
X-QQ-XMAILINFO: MDy2K60+Ok4FpXaZC4XLtqsCzWO7ABSAUchfROrXNlnJYdf5tqGeIIBt
	103rNPWU/Zd4z+kL/CTOmYWuAynNL88zEBBkxY6iOd/cwgVO1nnG/XE288YJmN13XbOJug8
	UxxdFtHOdNpkCZ+bbRekYS9ShGJyjDtnpkGlLtTGDY/PFj/NOtL3m5S4VBG2Hj0pnAAzScb
	B3gskOFE/ccFI7onRms30qviF/OHjhOYbHBzn9kXoFTUf7N4I69WX0/ETcHSk+KCWfPqhL/
	f28rGF5/ll2695ZlTchyhwb+6hJplbruU17VUzaj4icH40dgkDKEdgHjCsL8gjbmA95vpE9
	raN2HJzm3w63VdPaeF+/En5bKEquHhRDobOSsBt6pUjVOV0gFsXHzFDYAsBpb+fZOMZqCbm
	RJgFRPUWd4Dxn/LQkWCYNvb70ttxbpf66uC4jqHMugr+Dt7uXFwssjMrJz2j2xv4OMTsOUC
	pHjfnDC0BEz3qfVJCSH9fjvx/4EOLRFAe1eAIm5WJ+c4e7Q/0NoQS7B2D9VUHWavNSJZ9dL
	3VgoV6WTYgO0sgujktFnas1YqfBFfirnOvdNzPfzg/cHbEbxhOMezV+BFCPjsckaovmn1KK
	eEtMfvtWUFYHzFM8ltuK7qVHDJ94sHlb3quvV5rtwGmPFdhBMOWBzBLE+AB+jbBaVUG80li
	/heA0brWd0KJprV9yFOeII3Y5maexV2bZaCjqFv5HMEZfFPjvJo1kOQf+RxrBR73vkTshUt
	L7Z6dQ5jArv8BZ2P7++8JCXj66AncqVV9Q2b+Id53v5xDzlbh+i1TxFvPnxqgDe5tMPRuG8
	TSebQJdzPQS10VvTIJoc7pD7UQYCifjlTMAT6jga614GiyT/A0r8AxNymqZT0xojXteHYue
	dn/L/DKlojUbnnfzTuk5/4m6vyQOevcVQi+YizmfV3f1PvUF9PdMEMrsaEul9GcjJGfKrhB
	yKDn/AH2LQbWcWSdXYrGknLUQmcmkIDraIe3SJPNUl3cE3PCcLuEKPMbaLa34utIgqPDyXI
	o3o4/fah0A1w7bNRCKezRI+8OD04AQVUQjCAwGZCvT66pvW7phMaObYoj0DB63DXSXb7zs3
	g6jRGaqA28t
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

From: Xu Rao <raoxu@uniontech.com>

Repeated S3 cycles on an Inspur CE720F2 with a Phytium D3000 CPU can
leave its Renesas xHCI controller (0000:04:00.0, 1912:0014) without
working interrupts. The keyboard and mouse stop responding, and newly
attached USB devices cannot be used. Resetting the controller restores
operation.

The failure was reproduced on Linux 6.6.162. This release includes the
backport of commit 231c7a57d193 ("PCI/MSI: Enable memory decoding
before restoring MSI-X messages").

The following excerpts show MSI-X entry 0 on two S3 cycles. The
msg-after trace records the first message readback after the write in
__pci_restore_msix_state(). The pci-resume trace reads the same entry
at xHCI resume. Both show address high:low/data, with vector control
as the last word of v0.

  Normal cycle 16
  [ 1163.085945] msg-after irq=86
      want=00000000:36850040/00000000 actual=00000000:36850040/00000000
  [ 1163.087494] n=16 pci-resume
      v0=00000000:36850040/00000000/00000000

  Failed cycle 18
  [ 1285.211630] msg-after irq=86
      want=00000000:36850040/00000000 actual=ffffffff:ffffffff/ffffffff
  [ 1285.213401] n=18 pci-resume
      v0=00000000:00000000/00000000/00000000

On cycle 16 the address matched the cached value at both points. On
cycle 18 the first readback returned all ones for both address words
and the data word. The address then read back as zero at xHCI resume.

In a diagnostic run of 500 S3 cycles, nine initial message readbacks
differed from the cached message. All nine matched after one additional
write. Subsequent testing with the single retry completed 1000 S3
cycles without reproducing the failure.

When restoring a non-virtual MSI-X entry with the device in D0 and its
PCI channel online, read back the message address and data. If either
differs from the cached value, repeat the write once before restoring
vector control. Log the table index on retry to help identify affected
devices.

Signed-off-by: Xu Rao <raoxu@uniontech.com>
---
Changes in v3:
- Identify Linux 6.6.162 as the test kernel and show MSI-X entry 0
  after the PCI restore write and at xHCI resume on two S3 cycles.
- Rename the readback variable to actual_msg and group the write,
  readback and retry under the existing write_msg check.
- Emit a rate-limited PCI notice with the MSI-X table index after a
  retry.

v2: https://lore.kernel.org/all/86A15F7DC608A2E9+20261130075042.726555-1-raoxu@uniontech.com/
Review: https://lore.kernel.org/all/2210ce22-0a8a-46b7-993e-0b00d9b95d7f@molgen.mpg.de/

Changes in v2:
- Use pci_channel_offline() instead of pci_dev_is_disconnected() to
  avoid MSI-X table reads while the PCI channel is frozen or permanently
  failed, as pointed out by Sashiko AI review.
- Keep the single-retry mechanism unchanged and update the test results
  to 1000 successful S3 cycles on the affected platform.

v1: https://lore.kernel.org/all/4EDB2ADA2CFC5963+20261126064901.1798104-1-raoxu@uniontech.com/
Review: https://lore.kernel.org/all/sashiko-outbox-234935@kernel.org/

Codex assisted with the v3 changes and changelog in response to review.

 drivers/pci/msi/msi.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
index 8a0133a6a28632261c2f5efd399efddddd011eab..23f21ea46cb2a96403d173ea128db35b64c22e86 100644
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -871,6 +871,7 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int
 void __pci_restore_msix_state(struct pci_dev *dev)
 {
 	struct msi_desc *entry;
+	struct msi_msg actual_msg;
 	bool write_msg;
 	u16 cmd;

@@ -894,8 +895,22 @@ void __pci_restore_msix_state(struct pci_dev *dev)

 	scoped_guard (msi_descs_lock, &dev->dev) {
 		msi_for_each_desc(entry, &dev->dev, MSI_DESC_ALL) {
-			if (write_msg)
+			if (write_msg) {
 				__pci_write_msi_msg(entry, &entry->msg);
+				if (dev->current_state == PCI_D0 &&
+				    !pci_channel_offline(dev) &&
+				    !entry->pci.msi_attrib.is_virtual) {
+					__pci_read_msi_msg(entry, &actual_msg);
+					if (actual_msg.address_lo != entry->msg.address_lo ||
+					    actual_msg.address_hi != entry->msg.address_hi ||
+					    actual_msg.data != entry->msg.data) {
+						__pci_write_msi_msg(entry, &entry->msg);
+						pci_notice_ratelimited(dev,
+								       "MSI-X entry %u: message mismatch on restore, retried write\n",
+								       entry->msi_index);
+					}
+				}
+			}
 			pci_msix_write_vector_ctrl(entry, entry->pci.msix_ctrl);
 		}
 	}

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
--
2.50.1

