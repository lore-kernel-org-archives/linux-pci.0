Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482883;
	b=AQ/uWC9QrMzYmxtDderK1j+gToSdkqAb9t0Qme/QTYIpNC4NKXIyouGVRT7i6E0crj6B
	 Qtjg2l5tUJTkH87W+2uhKHhWS3T6P3eTapAp3lCkLPrBTRnJtzHNq96MsbQ5ZJnqRFoC4
	 jyRO0xEeuAZn+sv+VJonDrCbX0ziw8YfLr5O16CMVYzbdYpc3RkRyQGD/n2kJoBpCvKH3
	 AdFULSX7QLLyFdSTsJSXgEaPQQSc3QzhSb7r/cJEkPpONX8n2N+qvwQsRS3kMYvdrl/4B
	 dtH+g8+RjDaCgghPThM9cFKYdp7pzNFyJnX4SOIuvvZsuKaGphZyNevhCNpcivm/UnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hPO+AiQ5ia0zZZB8v+TowzkQmgoBWp8cmuf65EWIAsE=;
	b=0w6OluP8M0ev8FTIwGqrfe7zbeDRzozEzjIntUX5fKyHqg6eEzLnVb8rdzY3s+wpxcix
	 /LudHfyLrPCqj4ooElPCeaTfeYK4KB2IzOdlDjffpzkaC/3hqo5E2SPgjuEAjDcaWAQjg
	 cuqpCokxIiYCtNeaJ5Y6VeHRx0K/fudpco15JOPHWTn/FGm4q0I9Go6FfDAWtAD9a7v+C
	 jiYtEhsLuK5hUgYRAaJYGGAxnEToOrG9D3vrmh+TQawzk532jGBSK95vMEOSqsCOjLhNE
	 EB8jzb/4+qor/cSmpi4ZzQzHM40SISEH+VosbO7SGAj7G/qGlduwtjfIi6BeR5Ts0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THJpXTqC;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A55606A690
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 18:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A55606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THJpXTqC
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eab13d75efso3215340b3a.3
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 10:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482883; x=1799087683; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hPO+AiQ5ia0zZZB8v+TowzkQmgoBWp8cmuf65EWIAsE=;
        b=THJpXTqC+ZtiusooJgqPEFRb6520IOpSLtsYr1qi7REAanICZ/ZEdfaFv8nlc1lu8m
         3BjtczcW81wma5g1fvvBtuq5WJdlpvxu9XpoKnRGctIX0LdsgIHT9urLsh4umWwPMEYx
         Z8zVX8eCf7gITNO+9MKV++v6zXoS467HdgEdBv+iLMztiGZImo7rWgAGPAG1AoXMDsyX
         oc8Lp10L4Ga2Sa/YZjEOAMR3A/gjdPCQ33nh6Vm9LjjefMzGiVD5sSBvwF1cGA0FE/bi
         5hKVjYnkQldMNs31RTq1XMTczOSm2KO7FNst4LPJarHvvuJFJ6CYOER5fuSj6E+eYg4s
         Wx9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482883; x=1799087683;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPO+AiQ5ia0zZZB8v+TowzkQmgoBWp8cmuf65EWIAsE=;
        b=FO0I7+bd7xL7JCfviefg9oKc+SGF1tNuUNhX9Fa9kWMMbWFbjc4FEblxDHs3ITz1Y/
         ojD/huOm3lm+yn3qjsCZ9iHEQhv3AG6t2LmDk6zqe0bqgcQASgGyFn0MrqXoWVFpVfiF
         8F+4zTRw1gWnhmpAN5NZiNoTUJVWSemlCLwF98qLadT9yQ6T2FswZh82nsp7HDcUjxog
         KbNhedn0bokTcn1ETPDM3Ztmc6xqyGzcr2wBwDvpOizjIsqbG9yozLDomOJVFBr9QjVy
         m5nrk59NLHhvfctXKR9GHAx3px+72ubctus4yAx85pQ38LtytvpDIKX48Zr208kQnnun
         XaFA==
X-Forwarded-Encrypted: i=1; AL+hErH41W3MPbITYgYoRM8TVk2663d3n+x6KiUT2BfPCM0EuNMfz35LAy4DWtO72CNUgCSVpIztOME4C0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uE58toIxYoeoANhlvN8g5h7YgkRDzadB2ngl3HtbXtdy+ARi4i8
	EXg70NFUWx5mKlbQI4usAhCYzAUYCUcaemBi0Uuek3adxi1n3lCXoEYBoFAn8svQ8fNzg/tzpKu
	27qYGnc/QLuDU5DlygQ1g46iUTVkDp/YPKQ==
X-Received: from plwh17.prod.google.com ([2002:a17:902:f7d1:b0:2f7:4551:4dc4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2c50:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f7723850ecmr161967225ad.59.1798482882503;
 Mon, 28 Dec 2026 10:34:42 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:41 +0000
In-Reply-To: <20261223150337.65562-3-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223150337.65562-1-sieberf@amazon.com> <20261223150337.65562-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183442.3158889-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4 2/3] PCI: pciehp: Return -ENODEV if Power Controller
 Control can't be read
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

+1 on Sashiko's finding.

Everything else in v4 looks good to me; happy to add my Reviewed-by once
v5 addresses it.

Thanks,
Priyank
