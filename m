Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376580;
	b=idniKNXOjbvaURZYc0SDFfElbykgtBMxA8r1wavWzsD20Pf5lt1JYsfR4vS6z47LKdK+
	 b1QYYy7lK1FdW3a7WGIUnJzpfzw9Gze32Pj5i/K1h0I4LSFTCpEAAERApXrfW0jg+rCuH
	 pXvsqkqoifZfvMAkA4pdIVIqM8QW+PPvDKkZKFwJYxHZs9sLIN6d19mkuiWQaxeUKvCdb
	 ne6Qh1nKt2nx+zcraJrUySVXFOQ0HWB3gLPhkeUOl5MIymmwBDQk/smP5AUMy1BFOvODC
	 vJpyq/Hl0wc4CjrMdhdlsH92G9kmbIzxrvjOX07Vgr+jE2eTXj6l81HTZY5zq1LfW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
	b=HTWajaNbvKi88aaZKKyhYb7rkjD+BjPZZhEwPpyc3wBVdlKar4KDSS1N9w4ZoT+HqUmA
	 Fff+r1xnthz4vGrSHKB2tmFlGnK24++5iqaw4Xx0+GmzeG4lFXWzckQqo/TeGvOezPKcX
	 c0wstBrvLjcTq5NkBWWFNO0RvbRcXCfCjNsPN+6+mmjCG05pPfkslXR8b1RdN7zE9lW5t
	 soKnOXDaej24sDEsTbmt6TYzzTpyYsuKdh/MUnPth26SH7FbH5saZEqxBTtQERuicCBoD
	 9EjSPZDZwiWdS8rnvHC1pskg67GSeo7M1F0DKQuZoyvGYBOV0IAZJWM/VIfogx0x7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9B8606A322
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1320938a91.0
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376579; x=1797981379; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=NeJ3HOx8E78yerwFGBZXxS3fakBNV3yz/lVJzFbPk26t4QdK74OMyM5DX9NLbxoAfN
         M/7G5RqgKGdfEYVRGkn7JpFpymE5ERQLOSEZ0VWqFDGv7VmdQWmdccguPd9Obf3JsPVs
         8tqT9ApTSU01eR1nMZmW8V6OCF2FZp33mNZPqP7Niloyr2Te6DGu9ak+6GxwgT5Jh8jt
         zXnbCp2ljQQYLI4SUOoI1zwR81umwegEZlhv3l7B49viBrVIp3yYcMdJQ/K3S/4n24iK
         mgUFLCJHUBzrzvZqvMRguKIeDBKFU2J3CxRq2MxlLxNIByOCVpSkfKw78n8zFkhEja4Q
         GmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376579; x=1797981379;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=MrpcG5hk1+a/8kqjFNTd5jVEN4WCUM6rjrEyqLGAqGDSoGjRCeqW4dM3eBAw8HENGB
         nczOWBCRmYERdAIkeW9LH14K4zcoqgo+KN0GeQN3Vh7iEyAJkl4/KCyN7t7+kpSlRjMm
         VfTiUme16n44tFlMTjZNcFumEgAnqFzWcDN/y1IRQi6YwzjZkNboxvRxxqwCDnw7+Dma
         3gsysduUoESDhOAIjlh32xTh4q/KlXvB71f559n5ZP/awcYauMoKy8UFQEDbxxI3W3Ev
         oJY4W+QZhob3bolFA+5Z6GJeux16oxUKFoogg5v2RaxNsaztKe5z9BYDoh6rciMZUw0y
         w/Dw==
X-Forwarded-Encrypted: i=1; AL+hErElq1t8IjO82F9XaoPiDbG0uNt2yDgvGe7wSXI6kd1d9+ypmXIu4V3QcYF9aUCTS3CYnFHf0hRlktY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc7G0TfVDlBkMrwkGP1rOqU9taFIjnYe73ejWKHG+ZfquaGb+L
	G+HFB3IH9UdE9sk57et4HwCI3aSoMJLgneR+Jim8yKTAa/7MDBlnxCfRJ8STw1iGa31X7LqcEVS
	VhMc0RHg3mdW12pCsVz0zeUPE8SNJ7hRJUA==
X-Received: from pjff13.prod.google.com ([2002:a17:90b:562d:b0:3a8:8d0:61eb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b83:b0:3b9:47d2:ebc5 with SMTP id 98e67ed59e1d1-3b94c958b7bmr127477a91.19.1797376578856;
 Tue, 15 Dec 2026 15:16:18 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:17 +0000
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231617.142360-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/6] PCIe Flit Logging Ext Capability Support
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

Thanks for working on this. I went through v3 and left a few comments on
patches 3-6, trying not to repeat what Sashiko already flagged.

One general suggestion: consider caching pdev->flit_cap unconditionally
in pci_flit_init() (like pci_aer_init() does for dev->aer_cap) while
keeping flit_info allocation and counter setup gated on flit_is_native()
and info->err_cor. Right now skipping pci_find_ext_capability() when
!flit_is_native() and clearing pdev->flit_cap in pci_flit_exit() leaves
flit_cap unset on Cap v1h Endpoints and on systems without _OSC bit 11.

Minor note: on pci/next, vmd_copy_host_bridge_flags() shifted down in
drivers/pci/controller/vmd.c, so patch 3 will need a small rebase.

Thanks,
Priyank
