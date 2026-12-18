Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618472;
	b=Q6tMlBwWipL97tBTcqd3zgWMyyHXRnXGuE6u2F2ZId2ZgFE8l62VahHJnCEpfpbJsMWS
	 To6WUxNNFQuOPL1LeS+1e5DlEBWQdHhxrUxPPchbKipGvYW2f7Lj/LqNL1knuB9wDKq2/
	 iIJXSUKj7p26lNGt2N7zxqT9ao4Jx4utch/ta/HJmLiU4anRSY1PlHIFpHlwnS/kqLsgB
	 weRm0bINCg/WUXEDa7zLb7hbvVey+3tJG/Gc8XICRnnbK1kAp4xorLWb3OaVPh+QtyTaN
	 kAAPDPGA3ndsw9wUd22SsH/DoD8zAVYNdlZd+V3j8SaIR+hPsKnaon1DwmtQZ0zxKUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
	b=2Z8M4YdnQ3viQzp2gD5OL9bRcFtQxi4nRHoaXOd3bO9cA37ZAIHkIBChvlzuxjwvHGpi
	 TRIAhoZR0O/PSZbHwYowKaHA1Chfqo3R6HSMC3rpVrZ//hpqqyNyXiD0dGkLzPq0VGmiS
	 DwOflqYrhm6wyQoY6rJYNYonXyGx/Ec8jnYykCzH8gOtd6SRYyvjUbPwR1xBvquKiik2c
	 HpGLp+j7cENyvCkHrkMUKSt34czOt1lhNWRThZrdYyo3d2v+Lz0PCoU8Ti+nrQ8VRRk/o
	 U8/3+8lvr3xHuI4oL5T7+0ozjz243unfoD9qXEabshwtJ/Bnei87+ARvkwkhfeF6g/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB75606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB75606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804a635d4eso2834175b6e.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618471; x=1798223271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=ExImu2OC1FPZZ2qOqMh+YRFQVENzwysvjj2oW7S9hE/qSK8QDBlskf0CO7BKG5vzlJ
         M/314hYA8dHKzbzg3ikauMCitrwuWgCDHvPjknjEpxyKLuBNaThCnignZ79q05giUBaK
         39YWeciVHjQQ4Z05LNkru1bkpmwOgDHooP64DchMGhpJWkfLotETqPLzwek1DJsfPaZ3
         eAXs8ngohVoPG37m05zUc6bPaHnzNXRuLm3mRnPdF8k7NGw5i76kjgZdZhZ2pd1GHNqR
         IQA6xU7GINVWxwj4xVgkOrZPF0jzvh1YNUZTatE23EPSSFvtAPBxsPqUJgNEnwxLLH0P
         Om3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618471; x=1798223271;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=DX3KO9GXDG/f1RV1CGyz/bfyW564IlZ+H41QEiL5+J8cNLwjGD8Zs5nDqfmiU/h8E2
         6sKbrbVdGW+d18ZlzPRn7+9mNSSmXAI9C2R5ywS4jV/NDa2yYAp7zP+qGCFFvxiB6TVa
         upsIMSYM8UusiDnvwyFvPiMmxCLS9RP7DxZnc+VA5xnlpBQPAgct1jluWExMvNchhpiE
         d2ExeEgNvCvga4+8BIpK2MplsNW9hvtjMjk4J84UfR+hABHSJUXdlbx41CC6IP8dfa1+
         hYG9BQ3F/s5AqT0FhhoJ7OY0T1NKkJWdU91WiRGIeCHw6kj7n6r2sWsF7eqlB4nGCpMg
         lxYQ==
X-Forwarded-Encrypted: i=1; AL+hErFQasWLH9DAVl015+qc1kzImwdAGTR1w5VrukPX34uEqw+xIgAo5EJXZ5vZG18E3Iyny2470yH6C/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqoVfaII1fiBUgKn8WZQwgah4Mn/NAWa0ZAMf7B6s00CIqzYcL
	2XzH++akdW0IUKKLM6UZ+6VkIUDwdB8GJA0ymKwYQAZfL691ZJWw6s3WyFZ7r46pQMpd0yCf8F9
	ZqLu2O4z7pjo6lQ40oL4ULQTotAQvwWcB3A==
X-Received: from iohp25.prod.google.com ([2002:a05:6602:24b9:b0:9e9:e318:2af9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2389:b0:572:75e6:1d0e with SMTP id 5614622812f47-583bcc414b1mr2496502b6e.5.1797618470789;
 Fri, 18 Dec 2026 10:27:50 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:49 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182749.2253560-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 3/3] PCI: Extend link-up delay for AMD Pensando Vulcano
 upstream port
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Brett,

One minor note on setting this on the parent bridge in
DECLARE_PCI_FIXUP_FINAL: on hotplug slots, board_added() runs
pciehp_check_link_status() before pciehp_configure_device(), so the
fixup won't have run yet on initial hot-add (only on subsequent
DPC/SBR). Also, clearing `bridge->link_up_delay` when the child is
removed would avoid keeping the 20s timeout on the port if another
card is hot-added into that slot later.

Thanks,
Priyank
