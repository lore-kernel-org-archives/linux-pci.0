Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461052;
	b=yTVjuYq1wdVa6N28wo1y20hAWMKAv7ZToYlhAU2NWBemXTU+y1ijDd0HQPC9ZOXD2swn
	 uRHnLllBrfQERIaEkgsvEYwqB2kLycFTN6jaX4T+J8WpegSSW9OO0ZqgICQapvGCRkqe0
	 GdxaQlwklwrZegh5EsrsnsqExlfgfvsXN9bqFMjbNQTUTJfljHeiVyt9df5PijX0ntgZ7
	 KD5dB7aBSX0/u9vwhdN4NbJMSR+oeu0LjyCETONv5WKc/z5p8Q5GmWgwMdifiKwckjsVo
	 G1JUzmdVeJUvWSgMBA4Xdrsecx/oMIKwNto4ScUfqws7VMBaF39ieel6/+QP0NPa63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461052;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:X-Lms-Return-Path:From:
	 X-Original-From:In-Reply-To:Cc:Mime-Version:Content-Transfer-Encoding:
	 To:Content-Type:References:Subject:Date:Message-Id;
	bh=vmZ+PDvm15EFaBVVr1LUgr+WoCpHe1gsxpXKE9nm34M=;
	b=RylmnpCcQ2brPw7vKp8FwDxtcUD23jdjzfi7TrfELOycWlLTjN38HBma+RtHHP4zPlcN
	 1iq9fc0KUvIFcnLjp19ikDAiggg7NKCQUtiDathKQtP7J1BbUsoMwj0DkX+w4exOrqJt8
	 2sZ8parIuy26515pthJFQFLBn3t16QIF5OK7MdwrepSTj3H0sjxeDSGyDTuQbzRI00Om/
	 E+kiPHyZI3LyLf7gOwcdgvA86x5w46CMd1oZMUrmnVb3ejTstcFtsJ+y5r+n6EPdEkVbT
	 5VNNmfswB44K4RAwEQI9YVKG8C7vosCOPTS/M2Y+3yErQYD2Fxndo9rwccGWa794OiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qQybNFBh;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1022D606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 12:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1022D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qQybNFBh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798461046; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vmZ+PDvm15EFaBVVr1LUgr+WoCpHe1gsxpXKE9nm34M=;
 b=qQybNFBhHsN7wx0n2RPnal38oJrh8FmYn2iw7Krm1PcBknbsXkJVOnxzSsCf7WeVyTVWSW
 3/qgEHu0gEg5aH9+juqvxhbc5PP+TheZ87MjLkY8B/EVBPpcKuGcypBwd4w8OHBAj0zFuZ
 i0+hmYrAE0rTHbrDa3Qk8/q//Mwq0cO0I2RC317oct3bkvJrVZM367Zyvy230tiwvn0Sxo
 PXNY2d5OtLM0wunv2vs/MxulFkrqqDHWTjb5IT7EZTfMvGFIAkv4MJCoJ02oT6QvYTf4y+
 xp4KKPSBGrv7RTxUoOjHkdDd4izE/WrNh8MLg4/pD8J9VMEcgfFOZVRegfp8sQ==
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b325674+f65630+vger.kernel.org+zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
In-Reply-To: <20261222195503.423678-1-rathodpriyank@google.com>
Cc: "Bjorn Helgaas" <bhelgaas@google.com>, "Lukas Wunner" <lukas@wunner.de>, 
	"Alex Williamson" <alex.williamson@redhat.com>, 
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: "Priyank Rathod" <rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8
References: <20261222195503.423678-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock
Date: Mon, 28 Dec 2026 20:30:40 +0800
Message-Id: <20261228123040.12850-1-zhujia.zj@bytedance.com>

Hi Priyank,

On Tue, Dec 22, 2026 at 07:55:03PM +0000, Priyank Rathod wrote:
> Hey Jia,
>
> +1 on Sashiko's finding.
>
> Dropping reset_lock in pciehp_unconfigure_device() also lets a
> concurrent pciehp_reset_slot() trigger a DLLSC event during
> POWEROFF_STATE that re-enables the slot once ctrl->state hits OFF_STATE.
> Meanwhile, aer_root_reset() / pci_try_reset_bridge() don't hold
> pci_rescan_remove_lock, so once parent->devices is empty they can skip
> waiting in pci_bridge_wait_for_secondary_bus() right before the
> PCI_COMMAND quiesce.

Good catch, thanks! I reproduced both in QEMU/KVM and will address them
in a prep patch in v2.

Thanks,
Jia
