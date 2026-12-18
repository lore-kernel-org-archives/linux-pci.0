Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573216;
	b=b5a1AZ7KO+Y+T4xzxhwwYvRDHp6bAyiGkZLDSZ+O1b77K1T4Wjg/TeV87EQ5oDMYTCdA
	 cwHVlm09dwwcRy55BIDPqEgdixZd3xY8BPJIjEPWFWi6NtydLrmIzcSk3UzzYSUBoe2BN
	 mJTFwQViD2jgpL2B2rDBp25QkrcMeq1f5aF1WEXaXgvnUQlbCDFU4oqzbBXdQxyx8VgT8
	 o5drQ0zTA410eecY4wjQaW35eGKIv+ri0hsthV6+Wgz7z6VSL6J9IJq7L14MiMpdUMeLS
	 DQ8Nm0iP2u2xI1Aszi9btfc7Q1lPGgLNsZ8huWljL9Fj/aIWWmYE+Rzo+9gbEq8lIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
	b=h/irLIR3wOYa3zwzhcQcStiPhMe3CUj3kUcGMqGVPfL6NQA0j2ddC3wXA/pFTsh62vg+
	 uBdc8ZgL2SaHaPFjnBQ0vmlu7TcQNWSujhq/UD9RA6rVrWiOGgnx0Ss8S+YfPWzYbPNys
	 NLD7/sQOK4TCL3TyK3kP8lAb/oWPM2LNB4Bs0cSPKe+fPaRb84UoqLjJ4FgB/TAUzmTFp
	 3rpj+gsO+qyi0IfecGW8IFu6f59DuGZWKjacjHqzPrMhUE2Iw6HrMiJfCcGRkzMasaI7S
	 HdooixmJ3iipCQSJHikyMqa7GOU2FIcAmQ2UHNss6Rct0yYvHatViCVjQ8avxNA34+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P4/BRB0B";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDC0606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P4/BRB0B
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f048bc09d7so44955ad.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573215; x=1798178015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=P4/BRB0BmUXEhf/mw2fO71D9v+f78NK58ErUJISpVnuLKyMu2oOA0wsl+43tfAk6Bl
         BbNpW/Xsx2iGBIME7DNkvkJn3Zpk8Tv6ZctXUhl2SJT+/K+CPpKe4QB+I/iWACSHmR47
         4zefaWbK0LZjx48Re4Di5VZoO3gb8p8oQHA9bOowIWG2g6zqSIE02gcgU17vu+BvcRYA
         8L+l1Rs5A+FYhRkx2OVS8iDbpv53ma7IQRbjxLnGQKjJw1F9eHUEk1U11+eK/BnQZ1ja
         yagH0letIT4UyKZSLhZoiGTKiT6IOztgNwre0OBw1kKY5WKvxT7mhAdv9Wz8WR4phSkB
         f/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573215; x=1798178015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=TgacMuFOcjmZlaudMQC0VbIRjFNVIo4IICH59mdmYkQy2eS0wjDAp4vwli78d4ro0g
         TaNKBPDlt38+YQ2lEv/n5v7Wi4HBOORR8dsuz3v7qwvJP4gdmZkHWHFrzipTJiUUXSKQ
         h3rTo9rNlAcfw7t3t6jvr/iejkFqfjb8UPGPW4kEyx1/0eMd03EdmiXFpXKd/kiR9NgH
         FfYkcuA7EHVdO9c2FUkhWjS0icFmk9W/Cl4oF/BhdRfjGZoEDIpZcESnYGdiWmZjw6QU
         I92++PvEKkDgF+Mwsy/DtwHZcdVtdJqyloagR0gMC7Z4rmCP4NOXJ4tF2qykMkhKeHNW
         He6g==
X-Forwarded-Encrypted: i=1; AL+hErF3yMDnBY7MGQ5IYq8+20juKwwQeFsHkgBz+xx9yHM9Nbr3R/lruZG+zdMcxOr2yP1zY4qnlym24rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGidUJtcP1u3Fsm8n1JSV6GvAknLn8gJLuGeGRT5S4r5vEFlaRj
	9053DgsSVMKJO99hR7vINPKVDfUmFlE1kt/mwTDOGIf6fwk340KAggHKSyAnxHvySw==
X-Gm-Gg: AZFdTZcuQAGzzKFa9+068+jfZh4cEgA2vwlHzK0h8e8hANBT+e4uKyIEq3Hil6QdD/3
	xqKGIUQ+wkBtW851rtJUOZR7s3Xdl2+Lg5EBHDXOmUmh2YyU4Ha0dOxD9ixuV0eHkjtialsVVB3
	S9gzFenOgJnsgsomi1GedNQa6e6cMHfiTUDhACK94CNPdI2Wv5dsME3YtsL5AfnqfhK2iIMnbnY
	+e8FxmsoMiggogMVqwKcTL5f2WFhWNqge3i296bcLadh8d7qddQtYC4AaUliPYZnWCbCnlGJZ4b
	VhdKNtjfU/Fxw85K9GwsFi5ZmwRBTyRj5HwcRanDIYNvC52uR6zpLRg0Kz4LqZm8aoIuXIMaUr5
	XApIa7FiXG+wUQqj0Ey5yKr+tOxEj6+KOUQiSkyvcj7fFimUqy7Okxs8MP8BnJ6n+NzcZYS+erX
	EaUA6MUYGBp/nlZ61wYSaKKcg+fAGZuMdA6xakDAjvJHmYsEzTUnu+HTmOf4tBo3J6tz4qGtmzU
	J2QtmfeCm4WBIavLIGzZTmW7FurGdjFdv9DN9tQySjRlptd579PIzrTTjrUz3TUGka/WlPyMdet
	K4CygvCHUaYo7reTxdohF2CQ+fOWdqj4jsr/QT8uEq90eCWpv0yuAKc9/vTbI3NvhCapxlZjlOP
	jk4LupgE9OhtE
X-Received: by 2002:a17:903:b4c:b0:2d5:db38:8010 with SMTP id d9443c01a7336-2f568a30fa7mr1542205ad.15.1797573214734;
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22caada09sm667968b3a.55.2026.12.17.21.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Date: Fri, 18 Dec 2026 05:53:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
Message-ID: <ayTKVmUhmP7lIQ-y@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:24PM +0000, David Matlack wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

with -ffreestanding in patch 4

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
