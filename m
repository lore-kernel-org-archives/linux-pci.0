Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543952;
	b=IMXttEGyh2eivGwufPzkOl0/Bcv00NIG+8Mf8s6mC+8ej0oo7xWF3JBJWqxc1QNJfQGf
	 q0BrOiidGwEgAFxEhxMn96Ilokb7JNv/0/9jq1msWWIvATKRaQ/VGviQF/qZabD6d3QCn
	 YFEskEb8TRWP/WzLDNOohr36cWbu9ahjeV8i7eK6FmB6w8LjrO3U0UBb+XUqLFRs9pDJ6
	 fwF8jsRP0cHjVV4xi+e9DMggnPsi6dO6+8s4rAFFGq07Q/vUMEp4/qBXhDCA5VBVuIgJ8
	 V0nQTZN6Ph6wJhom8cELJnRc6Dh56jaVE9BBdYFuvNVejSFLCA3neCI07UpCEELQ34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ktrsNx2w8dc/Ima3IzOP8Vl6Q+z0LlN0YgA1YW0rRh8=;
	b=k/toZ/oDO7WnHLyOg+xjOGYf2qhKjtUPO8U8MgVofxsIgw6yv3d1T7TqqqS/ElA8Pl1N
	 xNxoZ+Ju/wNpb5SFuO/gSvg+EsbC+iDnieLe1suMjMcYG65G0/fhMiFU3L93vxrfIb2De
	 ElmUBLWkMuRd6GpgWxueOgbGKuhAPV7fQPPPZlGOYFZevsxnoUAV/r6IRrKkd64boVhlI
	 l8N3WmcY6jyV+TcOyct84qjLVQqtMb+28ulEB7OU2IibJwq86dxIqkjxu3zK0VsTxPHyF
	 b5LhWRPlKjt1oWj5G7VsC1fSiO5auKIy8pMprF74MKjSm3WTqGXLzlYFIJFsuEu6pqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1+p5px7;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97681606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97681606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1+p5px7
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1151400a91.3
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 13:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543951; x=1798148751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ktrsNx2w8dc/Ima3IzOP8Vl6Q+z0LlN0YgA1YW0rRh8=;
        b=b1+p5px7PQtn8Py6HOyGwwZWQZ0E3ZNt9QnkFeUP6Z0Br5VHHeXYKHEgu7rs466Hfl
         Ka3GPuBebS11S1VctL5y1WC9fB59Rs89uf8Fhd66xs7YqFMIXgGQ7Q0VePdt+b9nejDp
         EbJJHyA2rHN3Al1Bsxoq6ssvhjd8TqrOcIO0Vq8p7Sc6ytMQT9kbl1nhXtckXc+YL1VI
         nBggLqZrUQGMigR1kUMZ3yezJC4l7YyTz09aOrnFxGUVx2oXQ5BXXghbU5VjiZ1vOIld
         T0gPRigYhdSXJVMHFsj7boa6hdjmMAgJFX+N5quviLr2bB8pZyJ8xV6mpEUOVwICLxHf
         jgZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543951; x=1798148751;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ktrsNx2w8dc/Ima3IzOP8Vl6Q+z0LlN0YgA1YW0rRh8=;
        b=CH2a8+wWeBDJucrWsoZWxFxJESiJDUCmY7Q1a5aITsGu9pmNpKvh4mlJ08vPAdFBIT
         6gym29dj/rB8grTN80lTF3ggZhuR9NY6Ffql7RqKuYw6hV8NPrV9r89I/KItNtxcDRah
         WRvcJZCPX/mzRmy94uNmxAWU50hRdFnVHdk8pi2ajLamf7Ma6fS+qM8pKZUKQ3m6NeIO
         m2v/XMLRtzqudbkIPXLbXSp9MInmVcbklkBBi/IOddbo8SMZ0/LisOaO3MnMXj5sKraN
         nH1RyGFfd+PMzrJ6HF9je1kHI0/AvGRViMMyIKs2+b+kI413AIeewR837A4sUGnzm8SG
         N3uQ==
X-Forwarded-Encrypted: i=1; AL+hErFJZ+4CkfOQOMrsxcrA/n215z0xjv7oScn/aOru/0ke5FK/NR7NLffcRgZopn42aprxTStOaEshql4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtNYPSgkCYJePAS17JsAIYhQW9e5clCO1tIOean8boN95EPJJn
	H/2tMWiJ4XWkyhd9Dunoji+aQmbKSxTG5vKrM2jU8TpJwjBqKeX87cSzeW1Jg2/UBB7LRhrLGHw
	QFclM5gMjJ5HBLPqstaQfPP7fXPFczzir5Q==
X-Received: from pjbgx20.prod.google.com ([2002:a17:90b:1254:b0:3b3:f708:e538])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr2459511a91.27.1797543950727;
 Thu, 17 Dec 2026 13:45:50 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:50 +0000
In-Reply-To: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214550.2085984-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: dwc: Do not treat all-ones read as enabled iATU
From: Priyank Rathod <rathodpriyank@google.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: mani@kernel.org, kwilczynski@kernel.org, jingoohan1@gmail.com, 
	lpieralisi@kernel.org, bhelgaas@google.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Tianyou,

On Thu, 17 Dec 2026 18:56:52 +0000, Jiang Tianyou wrote:
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.

Looks good to me =E2=80=94 factoring out dw_pcie_wait_atu_enable() covers b=
oth
inbound paths cleanly, and the ratelimited -EIO handling avoids log
floods on repeated config accesses.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
