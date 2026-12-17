Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536316;
	b=ElQK4E+w/FARJReboNvC3AxJXl765e2l6KlwICyx7hDl4VA1Oh+WcyWjXp8Lo5+kAiAq
	 7tKvtCwb77K2tp81+rVuykxVLHpzNRtlYyZNTnz1Ghs/y69WzdRmZDl/mmEBRQaUublmn
	 z1/VkPGiNYfHI/qFbSBCyDUdmceDZDWiPplIY4Zj2PMiS12h9t0B4WqyiKlhoVXN1KcEL
	 alkqxtFeZO+0wU2R0eajcKqPOTtPr8a4FBLbSe3CD2zs3Gf0Q/fWK11M3P6UyAP6wNZUV
	 vZxardSiM+csuerH7Bt4RyDZbvQZEXdHqAy4D+UqllaaEXvG+jo/nUlNPsL2q7cCBDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
	b=dEZ8gFAwRlz8CqtmYM/7K1ty1PNsIm4M5pCEem0hXCXUKBlfQog2RKD2nzNR1fM2pKtv
	 6AzLKTYqjUr9NUA4UydGq5tvgfEN2VBKWACNXmp0VNUvaDOXfl/8Y6nJb5nzYUkkDAMAw
	 PjBoQxJWs1D+I20DryA3gd7Iduwg99pGBI9rIigm+kjqbjEQPOUqwvbS8AOpt1y4JYvvy
	 nSFNNt/YKop+f8ck8s6gAWgDR4kJ7ZK81IlRW7ZeYNZnWYZzL6Fli8jkp4/C3HF+htIdV
	 BEdJvsDDKpodvRc6DTBWFAkUQoLkvDkZIY36YSk50Za8yuo0NuxLMVVegpzb5yoP4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O39A9e3u;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48E6606A33B
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48E6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O39A9e3u
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so7095ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536315; x=1798141115; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=O39A9e3ucR5ELqV12s9NzqTWLX1QimCDOAncqPaElKaRK1YBzKc130qLbhydyvbe/v
         DsIu6jonGj9XnX/SPgWsTYcJenNBNSbqxkWaAEQa8Ksmjnw17SrpR54G7FEUFKuM9hG3
         9EZO+b5k55/2TzddXGPrp/Wjj693Rr8iG8he6PTcEdTOrCsnyh2NBQswCExpvUekwYy3
         Oc+gV954K4MIU1P7JZANeVSOS11ZJWrTd+qjqe1Yfaco/lbBal68qryed806AeSowN+U
         RoiTvLYxjGUxaFhGyatVYUligRf8U0cM8j3u+So/1OtXAflRbxo09hgErqCtrDc/Vu5S
         0CHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536315; x=1798141115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=0QOcUvul+XetVwhJ9hyJnNQhN4VzQfeGoFHvLmdqDxAFSvMXI9ZdEaBIr8n8IND7XQ
         tz3N/hjbtUL879Tm8npq+WIPry9APLG++qMGn9g1ntQxUwQxhP55XXcjFSg2apV1L5x/
         DMHt40fiD0JW7lzXCcAIeat+M9DUHdeaYI/QQJLzNHb/MqGLpEpkK1P/mLrknBU/5T94
         +olDKZfy2u2EfjdczmuDvdFeX3JHRqh+DIWN4mEy9CTdUahLLDomAjRLLfcLMwmUU/ct
         +8VEDct2Xe6QlkvK7tmu8aFnoBb5+bfX9O5bIfQdNCIj/69RYNlPZiIUyhlUlQNqK+Ad
         C6Qg==
X-Forwarded-Encrypted: i=1; AL+hErFjKOdbd2wGF6k/npA59ZDjAthAB0eiV/ZO6N+MBer6z6IWYmNwp0oaGod3/hvIojj3EBIqRgyMnkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLQUN2Tjt1ETHV3t8OjCsIxwLUGvUNNBOH8z+LDn0aTYbINJ8G
	+wuke2jA4tABOfBZZVJ7XrWX7WHHuZ0WYq65389718GKlztheV6xu2C+THOEOs0yNw==
X-Gm-Gg: AZFdTZeDdjsaQuAR6GitJhCMOjb9l7S9Cj/FX4XY5ALWRjd7z19jWc69e8QywvFLZyt
	OcBpullhcx8RAVQeuHrblVvbLmx+fLoPADJrayg1BD2ZDqGY/mfui4b3rYZqU9scFmYB//ZG9OY
	F0CsUZpLAjtRJr9ho9JCdz1u2voMQ3CZrLLEW0oue70k1+XAnPWbWuHPLZhDXCfz5OYrhIANume
	/QQZbxLY4ZKBuQbYe0vpv53hnVT/t6oQdS2jnx7qlORonpgsWlUhiLqia10pe0L2DuMuA2cM6ca
	fFgd5GnIulB57LRud4aJT+JobiZLx54R3iX/D8FFf44NP5+SORR++5OPEISoTLgKtWqBLCG3NtK
	Mq9s0qs8tSTGNOlUQNtI84OICEvGouHYDojG2quUeyN1l8OETUIKPO0DWJ9l8EGTzsca9lejPEU
	37Vn6uz1CBmDtpNPHHs6kER01NliQKBCfQ739ZF5jYU+KvjOLT4O0shJKIDeVGAB/Tee+SIdL7T
	Ynh6jgLKnRbiLrakAd+uUaxIOimm58E1eXis2gmSizFKPUhuYDk7qZZmiObjaZm6aTrUeufUqAZ
	cJoOJuV6xG6gaY2+7836X0kO1Pe85hVXGJnxpvzqHQelfwXIp5Avt3y2gEj4speeQjPV1rwpsWR
	to+JadbO2WazJ
X-Received: by 2002:a17:903:2281:b0:2e6:d25:d874 with SMTP id d9443c01a7336-2f568b62de5mr280985ad.10.1797536314335;
        Thu, 17 Dec 2026 11:38:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm9173964b3a.22.2026.12.17.11.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:33 -0800 (PST)
Date: Thu, 17 Dec 2026 19:38:25 +0000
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
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
Message-ID: <ayQ6Mf7kDU0aYPCF@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:23PM +0000, David Matlack wrote:
> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> Build with -fno-stack-protector in this mode, since nolibc does not set
> up the thread pointer that the stack protector reads its canary from.
> With compilers that enable the stack protector by default, e.g. on
> Ubuntu, the binaries would otherwise crash.
> 
> Fix two warnings in init.c that show up now that it is built with -Wall:
> an unused variable, and status possibly being used uninitialized if
> waitpid() fails.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
>  tools/testing/selftests/liveupdate/init.c   |  4 ++--
>  2 files changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 31517a07f531..98982cd236a4 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  
> +# With NOLIBC=1, build the tests that run across kexec, and the init process
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS += liveupdate
> +else
> +TEST_GEN_FILES += init
> +endif
>  
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
> @@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> +ifneq ($(NOLIBC),)
> +CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
> +# nolibc does not set up the thread pointer that the stack protector
> +# reads its canary from.
> +CFLAGS += -fno-stack-protector
> +endif

With LLVM=1, building $(OUTPUT)/init fails to link because clang optimizes
fprintf(stderr, "INIT: ...\n") calls into external calls to fwrite(),
which nolibc defines as static:

  init.c:(.text+0x640): undefined reference to `fwrite'
  make: *** [../lib.mk:230: .../init] Error 1

Since patch 5 switches vmtest.sh from calling "$CROSS_COMPILE"gcc directly
to calling make, this breaks running vmtest.sh / run-vmtests.sh with
LLVM=1 in the environment.

IIUC, adding -ffreestanding to the NOLIBC CFLAGS (similar to 
tools/testing/selftests/vDSO/Makefile) fixes it on x86_64, arm64 &
riscv64, while keeping GCC builds clean.

With that fixed (and the init rule / init.d changes already planned for v3):

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
