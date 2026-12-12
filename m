Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082879;
	b=M5CcFAMYCLtM77YPlUgqZEmq2tPT5QMtCjxVazB9Pw/q+s+JU4VDnpomYXyQJ5VY2qng
	 pzbc8DvcIody9bFsOpjnEu/qxdxaUAxQm8p8TJfuFj+6BbBv56JYzUc07U6ZfZAKR8IcK
	 iRv3W649LQP8mnBFRMliQoLXWn9hDioZT7Ha34MLOyibelWlB6H1W+haQ6GcccQ+n/ytq
	 fzlQ1ckajiJsO0hiTRhO7j5uOClgYF1efqBetm0OUK8b+svQNA2zRgM1Gr3ofxof4TfFz
	 Q1TwY20fJbY4t7/OgEXk/hokzrODD0mBg3ZUx1MbIAlTGcfhq/gLL68WgvV1S30pCzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082879;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NYXM3/hYP8BaiyUPwS+EXjWyDSGUd3KuJLhXAd2fibY=;
	b=ojbw0sJfyMcOWOzgXjtGKY5K63kOEjmeLSQGnyayXIW2N/lV6YOy4elDMrY4bxpQLTQT
	 5OIyFAmKZqvbEyGH//pxJYXQQTZdHDopM6EWZwKMtbplDQwuEIDoN55WoXXyjdyLHZk4r
	 uCFhzgb9ZhuGLSInEqLMa3n1k1Y2s6LEejP3yj0wsS84TA1FnLVuAvtpOxoi5JDLZH4Z8
	 cej/RxkGfCCo63dYXH0PD95brf+c4j0SZYwtAQTfrPfIy76alVTKJDrZ1/f8RFL4PPF80
	 I54p9HRgUi+Vs4GGT/8iabN5Q2xVR0BEjho8UntdS+EzSNR4CjnbWJg8KO6FCcNSFLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtb6PeWZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D15606A31A;
	Sat, 12 Dec 2026 13:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtb6PeWZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082879;
	b=1TudER6YiAh6tbljyE/S4brR9v89/vdqQrZblulO/G25SEoj4cAJyPG6Ba5ENoCx8g7N
	 6ZGwsKRPEiNc8BOYXWXNoQeRTn8gp963KftYlJLW9gbSvCiCSycAOBpT+jvxMkdq9z36/
	 I8HUBcDpH3tuJKdQzRYMW/zPl14BJrr8r5y6lkviMDkWhelReNlSeigSPpfY09S31Td4W
	 YI4bf4bGQhR/Kspyu3/IFAHEi28u3DXc/K5cJxJmGBswZI2lFQRMtuWQZYYBOxad6qbKd
	 /C0w6FK57qLFsyxC/S9hSolr3gh098on4N0h3XOieGXjsOB1LKTWgd00G44CynUwQwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082879;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NYXM3/hYP8BaiyUPwS+EXjWyDSGUd3KuJLhXAd2fibY=;
	b=kLJMrEvyFxBs7B6JenwC5AdRRDhoRuoLT7iyqAlDA0zLP0CxQ0UDoYp+Q6sTkrtjs60M
	 509D3n7drYh0th7+6OGypbnq1FP6AB0lzQyfKfP1HItI3VYGwtUS4oaiihSXiqjT3thhA
	 XJU/2Bj81TB3KyeuIt0YMZ8QRngsLlHg7kzHpiZhL/OELqG7j8YdstvIBjXjrO8s6aoJ2
	 dKARsSv0J1li2voBSElQT3Neuq+2pC+1BTn26fdqdQaXsmrymsahbSbgoXTJUtrMlNMBa
	 prOaioPlLcgBlOLDMroN6CqKrmn/0DQwF4ak/xUGdLc6JVEg3OAnsLYcTOVWvC6XyZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA7771F01562;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082879;
	bh=NYXM3/hYP8BaiyUPwS+EXjWyDSGUd3KuJLhXAd2fibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gtb6PeWZbklk+k8aC+kcvYN+I5Cl1sIgpcxZ8vLjUJPUfi1b7CLBpfhGB+wTs5of5
	 1YzeP+eXpLBq2Q1m3P4w7d6nEJB9UuRzGQWtpKWGUIkjdCLd9pAjqWHQX/sGa07Z8Y
	 Nr/x5V6eM4Fd/yRDq2mja5hwCrBHrU/J0oHECDWhc/wx7d8VP7qQtX7lz3G9rgd1gH
	 INn+IfSx08WeVwNdaSXDF7poIgieY7fdF+SwrR+MpqDHh7eAKvXkdlXzvtMovHSGa9
	 8K7FRQv0cJinJdmJN7VLb1Ehw0qtLqysjfcExM8lRGoQ+W3eAcrneQGwrwI1pmR2zs
	 0g4eIJodUlG3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7829452E96;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Sat, 12 Dec 2026 21:40:46 +0800
Subject: [PATCH v2 1/2] PCI/portdrv: Add per-device flag to disable native
 PCIe port services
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
Message-Id: <20261212-b4-sg2042-port-services-v2-1-1743d0a56c9a@iscas.ac.cn>
References: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
In-Reply-To: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Kees Cook <kees@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, linux-pci@vger.kernel.org, 
 Jonathan Cameron <jic23@kernel.org>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082877; l=1894;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=ueGjFs3cHexgialUWo4ztIUv6+a0bpJR+TlMYwmARNo=;
 b=PmLJFWE3bWNmQ3lzbbnxrTfi1S4R4XWlz7rM/4LbntuNPc4O9RoiBf+aiA366PPXw+VhhSCb3
 Mu5D5LvZgI4AdbKj8rcRbT1/iLR2GB6fZu3dKL35df18swmce8ohUH2
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

portdrv allocates one interrupt vector for each port that it binds with
at least one service. On a platform whose MSI controller has few
vectors, the ports of a PCIe switch can allocate all vectors before the
endpoints below them are probed.

The pci_host_bridge native_* flags cannot prevent this. They do not
cover bwctrl, which is often the only service on a switch downstream
port.

Add PCI_DEV_FLAGS_NO_PORT_SERVICES. portdrv does not bind to a port
that has this flag. The port then gets no AER, PME, DPC, hotplug or
bwctrl service and allocates no vector.

Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/pci/pcie/portdrv.c | 3 +++
 include/linux/pci.h        | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index 32fc623dd41087c7f92552117499359fae4c73d8..a9eb711614cffac6fe25f1fb4929b4d0ee6c6e86 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -688,6 +688,9 @@ static int pcie_portdrv_probe(struct pci_dev *dev,
 	int type = pci_pcie_type(dev);
 	int status;
 
+	if (dev->dev_flags & PCI_DEV_FLAGS_NO_PORT_SERVICES)
+		return -ENODEV;
+
 	if (!pci_is_pcie(dev) ||
 	    ((type != PCI_EXP_TYPE_ROOT_PORT) &&
 	     (type != PCI_EXP_TYPE_UPSTREAM) &&
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60762b7095f05d83605200ad7a8a01..922b5f9cc55ca589d4c8b2db82d59304f3906514 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -266,6 +266,8 @@ enum pci_dev_flags {
 	 * integrated with the downstream devices and doesn't use real PCI.
 	 */
 	PCI_DEV_FLAGS_PCI_BRIDGE_NO_ALIAS = (__force pci_dev_flags_t) (1 << 14),
+	/* portdrv does not bind to this port */
+	PCI_DEV_FLAGS_NO_PORT_SERVICES = (__force pci_dev_flags_t) (1 << 15),
 };
 
 enum pci_irq_reroute_variant {

-- 
2.47.3


