Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921474;
	b=5Nr1c8oPOuJirOrpqPv/c6hMwnFn+MduTq857EeYCBFbTruFhbLe0mMJKxr2aEDCWdPP
	 PuUWTJVO/pKTz6Ag8P49JqR0A8NLEFDdPM191OD7SI87Mihvq+aR0SIz98FHFh8O9yvyY
	 E0uQctLjCiMpMXfagHZzvc/V4Qf8V/Wcj6oi5Z+zGrEL4Yv4/gCotZm+Obq+NJ2z7iZNa
	 ATqECqg4lF98LrNfdqSE7b6R2xmCDKNTLdXZWe0Chw3BKT9IhvSmVA4QH96HKjehYIBio
	 UGD/bU2JIy7QgpP8WxUcmXc5cgNFYC64MF+ITf0REq+4/WXxxMKaXmJnZ9ZQT1Sru7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
	b=YQl38O2nqoiCPqeQWoMHLcwJ/NTJ13j4XUFGSxE5B1HxAxNoHwVceYg6bUqWlLf+CpfH
	 iFv/RMY7BDJE2YNc/lUfOMPk7cw1vxP9rL3F/st8eqTKrAaL6yJIpvhxGiUFjvhM8wQug
	 qwkfa6hsnzSzHsEg1+Xx7rRscRNwqkt2pBb8K3BidZHNujiXIC+GuUi+3WWnbeskZEWxn
	 2aL9cCn0vIvcfqU/pbgzxxkgTDS5e4Fx34bn7UCNcqacnT3zs0m6AbdkXqjDf5ufg8YPD
	 SHPgwBR0lVPVxyuocV9eh2wVjJ9d450pgf8dsXgcYKqdWJzLrvrxyDu4DBe60sLNsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TPsd/+6u";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4CE606A338
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 16:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4CE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TPsd/+6u
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so907398a12.1
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921474; x=1797526274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
        b=TPsd/+6u/Jf3acILv6YRB+iW3mVVAkIevIuscpTwhz5ARwuaVL+NVxgNrzCOJ0l+a5
         HzqqE09ZpyuNw0Sl7s30seeGHmGrZdipAroyaPrraDd0J8sorWdgATtq8ofuhdMGU/kI
         +/EpL5EkDXDHRwrNXJbQm7CiUDqAW48rptiuLbkiS7n8NgP5rXCYDSUMOS/CskCS+65P
         hwVCicbojkeoz14euWQz6R0BO2/dSF31sqrfXi+kIW+Ic9oG5uU6AP6JWILZbw3X4ITE
         z4dFAC5vUMO+Y44pFBeBl0mUY5GG5YI2w9M5jJWK6kOFtGWX/DRQeR/oXYLNY9hDiCIO
         TWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921474; x=1797526274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
        b=luglf5wlCA6qCz5klOQBNLAAzHIStcgcQu6UZFkTLcuacv2AEuFOjPfdAnQ9D8oIuz
         DEI3gbOBgedf7/bRf4xiAkVS/FsHLcGxs0VvWkn/bLmEjBijG+qvA1Qed3eJSJkOLvmC
         JLIzRgfe5VZeg+CYkKJ0d+LRbemiTuLnKYSh+GNeSvzcD3h2IvdN9yh/K7vYE6F2CZae
         XdFORdEp15oMbaT2J02+py0f0BLWR9CiowjMa5aJ6Ah7qhhfvdAQmKdkwDvk1jpS9BkY
         gk35/FomD6q201o8p6zk5IJALq/6QyQI6Vg3IUxmtTHpGFmPBzR1yfjiUdJy4M9+91a9
         piZQ==
X-Forwarded-Encrypted: i=1; AL+hErF8nyuUUrLB/DuopZY0/MWd+d13CSXbEDefnvBOh05iyC5VLrRHMEi5AYRGnJUdiZr+26fyMykAIhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kHds0xc0dASXkL8CovOpBRk1xwItoi2wsHfpDq/Qqn5oBfmq8
	je9je7XxdHWq+4Ap/HcveUNZlMyOa0Pe2/JOI4MeTqzjvAHZDI/SKNyE8cqdhbqlS5SxtmHJvem
	K2G2rHbLccmU0viLwfP/is6AlJD0E9nGdhw==
X-Received: from pgca11-n2.prod.google.com ([2002:a05:6a02:638b:20b0:ce1:754c:5d07])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3282:b0:40a:4e99:5aae with SMTP id adf61e73a8af0-41db15d3572mr2695685637.27.1796921473300;
 Thu, 10 Dec 2026 08:51:13 -0800 (PST)
Date: Thu, 10 Dec 2026 16:51:12 +0000
In-Reply-To: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210165112.3373872-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 0/2] PCI/AER: Fix and document aer_inject's aer_mask_override
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: helgaas@kernel.org, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, ilpo.jarvinen@linux.intel.com, 
	dave.jiang@intel.com, prarit@redhat.com, ying.huang@linux.alibaba.com, 
	terry.bowman@amd.com, corbet@lwn.net, jic23@kernel.org, 
	danielmaraboo@gmail.com, linux-doc@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bjorn,

Gentle ping on v2 of this 2-patch series, which incorporates the shorter
Patch 1/2 commit description, the blank line in aer_inj_read_config(),
and Daniel's example update in Patch 2/2.

Both patches still apply cleanly on top of pci/aer and pci/next, and
passed Sashiko review with no issues.  Please let me know if anything
else is needed to queue these for the next cycle.

Thanks,
Priyank
