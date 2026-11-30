Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042316;
	b=hb5qi/tg7/xrUkf0BZa9XKiJYMqGKSU/r301DGYGl0NqV3SCf6dx8koIqP+m1Bzs8A8X
	 yEs5EtvaQIj+CMy23auvM6w2AVUZ8Q6s4+doH4685ESHlmXweZjIfgsjNAmLBYE8aAW55
	 jR2pYJnv8jmahsxa+jfwGRPrw8rnJdDv51v7ZoIB6l+6/FF5g+EaOJ+6T4rDmGgPyK+rc
	 MzAtviL/AOAusB+iIh7+2Qz49xI1WouCJjx5+kuVIoleDGYEG/Xcq7sohPgdZxvFtfJIP
	 AMmmhR1QrG91TOgYJh1+f9DneqP8ZwjGt6lvrNmwvAFFkq9PUAsCS2FeuE69z6xLIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iurgnVNCT5uDyMueViS9ZL3xqeeJVFFiy4cE5Rril00=;
	b=T9OVSw67/k0nZOvITdsxEZyMZkdWRgLOs8Zeyr5hEreSTHdM3SqCyl8Ax5xYD5vJqkpG
	 TAQepdGytuFXIat0voEnN/ZhjsOPrZw2FHi0q89ozgPb057YG4Vk9kdc59G/0ErR5gPI8
	 /kMMFZzmILqG4mgQdhhK1ONxRsrPnF+EjA2wrizykRmILcqVy5AMq6hqnTk3bbI8sywtZ
	 OeIjSwLP5Qy/MlYs3yN04ZOH9wEOwByKz+RedpMw3GhHiNl6X055s2KzxJ+7xCGQsgh78
	 IQeW/q4K7NEBS1R5RUySHMRoz7tAx1ATsb0wmbgHHtJ9+7MthHml3RuiHWRuHpoPZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqhV1655;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFFD606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqhV1655
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2750C1F0089A;
	Mon, 30 Nov 2026 12:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042315;
	bh=iurgnVNCT5uDyMueViS9ZL3xqeeJVFFiy4cE5Rril00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fqhV1655YG+AzuDmhrtvJC3w6QscBsh4bDtBdpOhCWPjn4SHqBh+h2dcVIL/jR4kO
	 w90iPf99w3OYUFcWPV45BTzLAz/rsJchGVghQiajrmSrjtvVIe6I0yqkcDYI+rSrys
	 LpYbdXhqcnzZDW83GWhOMylPvfFGJYh5+ErYDy4bLT/9f+OUirxkMHNxdEblYuyZuX
	 17uZ7a2IvXqRouQhWh8FQpEMrNYykcrzkXGx0K9PwqESiWxwGoMujHtsSDMtXr+TN3
	 1g2pJy3abZ+ND6Fy/SHhWMmvwr7m8lv0AxKXRGJPQA2DmvjKLwRG5AwteTBGZTEPd3
	 2WwP4UZdzN9fQ==
Message-ID: <sashiko-outbox-241076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] Rework M.2 Bluetooth instantiation using the
 auxiliary bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:38:31 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 4 and 5: no issues found.
- Patch 1 ("Bluetooth: hci_qca: Add auxiliary driver for PCIe M...."): 2
  potential issues (1 High, 1 Medium)
- Patch 2 ("Bluetooth: btnxpuart: Add auxiliary driver for PCIe..."): 1
  potential issue (1 Medium)
- Patch 3 ("power: sequencing: pcie-m2: Create auxiliary device..."): 2
  potential issues (2 High)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-pci-m2-bt-=
rework-v2-0-922fcad88987@oss.qualcomm.com
