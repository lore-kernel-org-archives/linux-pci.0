Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974031;
	b=W+gJzT5eoTjSCUygTLQmSTJiwLW2bs17phPREQ3Nn6Ikl8zq8b9y+UcjUw/NnghkfP+y
	 V5YtPZlrdqVtmyZpemU7G7lygEZQlIWTnEfj+MonKouVgoyxrnzDS1g5wgJTFdCuAY3UK
	 qQD9/ZHyKtm15WZp9M/mx10UyUdQ0+Aiu0bJg6KxWqUw0zKA1p1ApgDzN8XsIFNoV9SDN
	 UgalwP2Oh/8sOtN/gjZXE7aI92BBHgr8NHgsuDzBMm6jMkbeIGVeqte/2hA2KorGoA1mK
	 Ygax8/0eKvRVjzw6yCR3u2HCgmieBg/jt2iYRWOqKl4+OQpzc0XiNW6ukKAT3sD/yKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I+rba9Vz7mZhVwUhIcYZf1ZeniwuY0zkAKPPW15bFYo=;
	b=MpQ/MD8fFUf2ea1V+cNsWrSjjZ9w6jtVk4xTsY+7JUePI3T7YVQa1EdIkwF380gRGO9z
	 lKOpq1Ay5CApck2pD6XoRDk4jD0fuBcUV4JXb6M+eGJwX2m6B9ZaOsiUBJ2uJMJwZA0p0
	 fpaWClwifmc3eByWWRPdy1G/KfI0JGBgLb7xUTfpA8qnzDuI7+wG2M8IkZ6QpZxDiS0Qd
	 n2hkkB3mmDQjt78zhmONWwJw8VJp7wDWE9+O4I+ieLN9z5C6B528ZEJ/BKsXD3TORvr30
	 zkjtYef8Sl6Okr5SCXWjEz20pOOkesoYUmW22yaXfs1tzv85s+Oxn0n2Xbd2PYffJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhdNk50p;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A387606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A387606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FhdNk50p
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so1381419b6e.1
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797974030; x=1798578830; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+rba9Vz7mZhVwUhIcYZf1ZeniwuY0zkAKPPW15bFYo=;
        b=FhdNk50pCcX1kBneyjwwtonjv6xuwkPvTQQoxSRj+15ciWn8bYNh47zdR6QDWppCAQ
         BR/bnRsq6BdGhjDbAd8KuRTVEVSxgpitlZad2ZU+h05NDUXNc34HVZ5phz4nBQSYvnD0
         6s3BiMio8B4OZIQ1b5WHQQwusRgzOde57RaKhztfo+Crug3ycKRi1lq6djNjkgyhEjIJ
         RCdmODKf+rXSUvwlMAk5QdktChdh0nHJsZ8lFv+bW9l8NL+Ck/qBYUf5OXQJyYJ2nDLC
         w9nNqsIeGPMlOQMFm9CJOr9bbF2rZ8xIdtWF3usRB9CptBIf+CHlhvcEMY6IIbpP5deq
         flOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974030; x=1798578830;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I+rba9Vz7mZhVwUhIcYZf1ZeniwuY0zkAKPPW15bFYo=;
        b=GPLRgoLky6vc0RNe7ILqX5KQXdn+AP7/Zp4e+IIhVBlRHzoDVRKI7nWBc4OcEVqqGo
         D+uQFJ6bREzrCzsXS2p7+KEWXpSu92PgJyQ4hqk9snqAJ997vmX9VYF93ZblNGjCkizb
         G05a5TMvignmkxXq0MMyWQ+9U4OZtzQu0Vuf9C0HMfdzz1MxnazqP55pIGk7NikqERAC
         A9AkRZNftnvNOTXp/GGR8QAJ079aSR/tkXG0wQApq4fs8VZ7bqNnCQ5OoQiz+UWR58Lm
         66r2n2fikGudDVTD55bnm+ymRfg+9NRW3b5SyYztPgbOhJ1PJJ34JBghWC9arz0e928W
         CglQ==
X-Forwarded-Encrypted: i=1; AL+hErHMpPyPo2ZFe/kCgCJcCTl56cA+0+rIpbC8G2WW4bqjbbHh4YduFsIJiGzntN9302qfbN3PbwPbaeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN+BG8xZ4TCA6N4Hw9Fuj575f5WmrsN8sTigbU6h3nS7rTvWFy
	OzQUwajRpkmbNhjWipGfF37mNJV6jSjMGu9k56zi+GVfF2fiQE1jdoxNah/LVL2B5FxucxrszHg
	aRn0+QUQhVHgMdpk8m0F/iiisUrlulHc65A==
X-Received: from iozb8.prod.google.com ([2002:a05:6602:3308:b0:9c7:67b2:21c8])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c121:b0:583:79d7:839f with SMTP id 5614622812f47-5899a49736fmr2763268b6e.2.1797974030097;
 Tue, 22 Dec 2026 13:13:50 -0800 (PST)
Date: Tue, 22 Dec 2026 21:13:49 +0000
In-Reply-To: <20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222211349.562238-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/portdrv: Don't clear bus mastering on ports
 without services
From: Priyank Rathod <rathodpriyank@google.com>
To: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Brian Norris <briannorris@chromium.org>, Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, 
	venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com, 
	ashok.raj@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Hey Lokanadha,

+1 on both Sashiko findings.

Two other cases here: if every pcie_device_init() call fails after
pcie_init_service_irqs() succeeds, pci_set_master() already ran before
the loop and stays enabled with zero child services. Also, if portdrv
probes first with no services and saves config space with BM clear, a
later pci_enable_bridge() won't update saved_config_space, so
pcie_portdrv_slot_reset() -> pci_restore_state() clears Bus Master in
hardware while dev->is_busmaster stays 1.

Thanks,
Priyank
