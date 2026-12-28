Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470896;
	b=KiU33AERYreXGa5nE+jw50yxoJbgWQa+L9VLpGfYC5c9viCDNycqiVQas+u5p3b0gLXU
	 5hZtCSZZJTR4vAW/BAKZIfQISWzXkGPFGJ8LT3Mo9Erhx9dpUH3F2s968FFBfqaNyJLQf
	 YCc7N9oeCVB+3sOXuJVkpdmNoelYPMLdFvXmU3JAfDl3ovcK5wpXInYFZtVsoSywJNZaU
	 GRmFGrM0BkSffpaanf/sB79RcTARqagPNyHg1AxlNFKlCxK6LwEi1Wj2ON6y7v/rVrUT/
	 2V1DgMtN0v6DkToXUBjnXGSYB5S+vz1GOXYVOmrAZ6MGvf1LFxEyN0GMojxQRzpNkRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=0JIks1iNrUcrSwfMP6HLheWmt3fTMnYtNYhkQEj4zyM=;
	b=UgJZ4osN7VYgIvlXfJMQxZBHvnTiY/h+yjPmlxaMhbr0207kIwP3ArYuIU/0H5e4+AT8
	 tpLRZ0RBzw4295JRv7R4QxfD9XI25pCbfywKor2Momv+RLwpx4cj1qFI8vvpBNN4gcFZB
	 szbTIjhFVKmWzp4/jdy9KdV3gCOECoYR++bAb/GvuuyqvhTtrfRgwrYirCVOKW112ptcZ
	 TbKfXJ46WNhJaT9/JST1mDkm33O9Hp7AWDVrNuVRseUZsxA6/7aOJLt+1M+07Pvs03Obx
	 tK1ssoMuisZNiMBzsjcj2Ahib1gIR7fJKJ4Gf6dE/NsI407KCe98O2p4hwC/I7ehxLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPHA6max;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CA5606A31F;
	Mon, 28 Dec 2026 15:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPHA6max
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659811F000DC;
	Mon, 28 Dec 2026 15:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470895;
	bh=0JIks1iNrUcrSwfMP6HLheWmt3fTMnYtNYhkQEj4zyM=;
	h=From:To:Cc:Subject:Date;
	b=gPHA6maxMd/yONPFv34HM8nzSH6iZJmqxKVWq48IyOkjRJp5G7+A9rU4aactXy1yy
	 MunRUIR+b8Tz7NRZeBAPqeNFfbrHB0rXjla3GuwwmnXBf8mqloaemazIFveO5PUaiy
	 6f2DRmWNLFACc8MoxInxqeWEIPEFae2sVx6lFCqNntU94oSWlujknkzysLBPImoGoD
	 i98P2yeKGV5hdd6lsMFTRU55WcOEoTJlZzZxN2G6dn4e7aR4tCJAc/q7kxDA8LPoiQ
	 Kzs8qgMiHgX+GiSMuK6su0TUmQVDWgRwVzyXCLtdda6TMTrlw5c0Kx9NFTafqc1xPz
	 mRITIlu7pPNfg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PCI <linux-pci@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v3 0/2] PCI: acpiphp: Fix acpi_scan_lock locking
Date: Mon, 28 Dec 2026 16:11:09 +0100
Message-ID: <2437768.ElGaqSPkdT@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi,

This replaces

https://lore.kernel.org/linux-acpi/6061971.DvuYhMxLoT@rafael.j.wysocki/

and adds the second patch to address the deadlock reported by Sashiko:

https://lore.kernel.org/linux-pci/sashiko-outbox-273021@kernel.org/

that may also happen in acpiphp_disable_slot().

Thanks!



