Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576686;
	b=PCQH6WBqMVieFvm9DUg3fnYUDN2TjQa+SvSKcl/56ygNwWoMuaJVrjPz2mvrU6/k2How
	 PAcjjzPpXNRHH2CkXUrfFFIbbb20oJUeRMrL9v7IrFvC5T3VB/r0YSiDqINAS4WJHQL7/
	 X8aUWmeGeWpxkC5iluCzXM8pG4Cm31tyXBJBtqGrZ5nIL6z0aszwoFKWwlKe9ul8UPjJo
	 PIWm1LUhQSkQ7GEcheO242ailXRcg3Y6zdj50+QUS5krjVYfi4D+AY+hSWDwdGdDMtZfo
	 +QB2dXu1Na1u1L6fQnGosNd+cRQf6w5mbiVFVgHQt3yASWRVpZz/V9vVls/EFpcZNBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
	b=EJAtTYEaKChn/NVMvm4PAvdaY4jcHCeJaVUxxIxNQJ/WEfJFUmVO73pQiyxfDPMSY7n7
	 gd1PcJ/yKVmXJZq6dhwxfdNNJRl43D/B54WkRWcxuIHJuH4HLIGbFW6rx6aOPz6DDpHzA
	 wLtdMedUg3TQqiPoU2jl/BF3TgKj2O10gtsjQV/hGCrMUuVNM+4JVLDTAXeESobo+EBzQ
	 Wo1aiyXTq9C4Hp9jjoRdaoqCwT9D3U+Nrrh8G3XKRNNP9KAKvDrO6KICrb8oPqBAAphSq
	 0itf8H39s3FqS0doggPPVbTG3pjpBiAl0EVRQpr8F5bNL6fKKf8WjM5aosrOXZeSwDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="F/rUw0pT";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C444A606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C444A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F/rUw0pT
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so39145ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 22:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576685; x=1798181485; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=F/rUw0pTJ1zHbPqBn8sSpfNKMqTFjYfv+Qdypab4W8bCWyecO8Yfz9WEtlyvIWuukh
         I+OnIO4XrQc92+TfeYjduyl7ohJKbzrVX4AnkCBmEqGCFUrI7p7lyy7qy820AH3oo+I3
         AUuZge+0hhG2RvrMM/0yrIdUpZ6CtqySuD1H6vreOH4Zdf1IJ31jg1G0622Qv8vM4uC4
         kPJgCmHvvtUXfBNcPSAf2vF9D0fKz3YDag84ha/D8iFwkjpLOsP3lWK1AUsRmftmktXa
         VGKpuBk/gcYAxi7g0WrEiQzH68WMevAgvAdTQgn5ifXSGqpgA/cwVNEmFrwUa3/+Tx9p
         jKVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576685; x=1798181485;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=pCDPmFwyhiiAMA7mOGNdQPk9lR18Qx+r/hce4zisHTQNSSEKtzYeKWtL5nG49F7dpg
         8HKyuRhvfKMOdk2/15Xfr9AlNGnylMgK0MxliYmX2lFAlRrfo0/Z8goTJTMFbKKcUdi3
         rXdJj0sHbbyYNz3ldvzFNtzUnK6s76duTNFw6UgWXRmr28TIIJquro1LVUAOsM9oFW6L
         himycmJpLQpxAhm2xAPOM3tDdweI8FkvzmyGyk2mnhl0Ies81tDyqVl16wiQuYwSQw9K
         REl/s+EGhG8U9x09fkfJQ4GEXbyrPgvtzT/hT5F4L/4jXKKDjrS0AYhc/xP5mvqPjYC6
         sIog==
X-Forwarded-Encrypted: i=1; AL+hErHlytlENMXnRWNgPhbNC6fivybejt783p2/P0ZkhjoCOuS+IiAEE8aVlHw4fQHjty4EPqg7Ql2QkBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEmljmj/Fxwy/6H1hbMYGIzoJlMS2RdnJ10k7cjUytY8fKpeym
	qs+ZuLOW96fsdqIzMbEuuWIvf6YnFBaHyONUb9NWyo684NJxLa3I5xrxQHJLYUGIfA==
X-Gm-Gg: AZFdTZeu5C4D9GGo29C5gqYxdsAzxO2fVl3qia52ca/QRJwojq3Rfv05aNh0qI3d+zr
	BbmMD7i/Sfr31PTHSPQ08z1B99SKj8orrIMTKOfNRWRij8HvxJ6mXp5pjZuYC2kUPNtNlRpoh69
	7FfAKQf/S87WB4Pg5IxrsMvHAsLmpo6eF4Oaoz84iNf4sEQBd++EV21kE8TeaGfx1A2783n9Wkr
	n35RF3wWlFRIHh800usDjKlkuVRWh7ZnJDdTKwJ5QEW8EmbGQ7DvLITyZ2vT0uOuFdWvao0B8P9
	HIJob01PCebOcl5irSWFn+vTEpdg6W3P8L2Yy8yqxo6bfGByDVC37KsBCpbjcPj8vGeM++G5+qc
	VPRxe+ErqWmSGN6VZZxIFq1vVRll8bHthw2CmB7c6fzpxpqfzuWaDLFijJglie/Mg2wi2HENwPG
	Wu1XzuT3ZVgpUXiqAwcPk5xyTiBz4EARPqnBLn/kShlIKNcX880/5qvFh3Cb6UEToTcW0D5vkEg
	TfEs5YrRa6mP3rQEmcFyXCMwN0JmOhTm1tgiwku0zs5PqBpeGwz2xwKXd5+k/cIpmde83aCe09r
	8imuG6L5lfATK4J6E1X8Kj0wig3gS5ry9trEYDu4RT1L349stfYUoMGv9PufBJC/JTewJ1rfmFa
	3+VQ4kKs35vaW
X-Received: by 2002:a17:903:1a4d:b0:2f5:4ba0:7faa with SMTP id d9443c01a7336-2f56d05263emr899325ad.31.1797576684308;
        Thu, 17 Dec 2026 22:51:24 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm88948045ad.12.2026.12.17.22.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:51:23 -0800 (PST)
Date: Fri, 18 Dec 2026 06:51:15 +0000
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
Subject: Re: [PATCH v2 08/18] selftests/liveupdate: Support a different
 command line for each kernel
Message-ID: <ayTX4x36NN84tyFw@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-9-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-9-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:27PM +0000, David Matlack wrote:
> Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
> definitions, which are only passed to the first and the kexec'd kernel
> respectively.
> 
> When either is set, vmtest.sh writes the kexec'd kernel's full command
> line to /cmdline_stage2 in the first kernel's initrd, and init uses it
> instead of the current command line. This lets tests check how the next
> kernel handles preserved state that was set up under a different
> configuration.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  tools/testing/selftests/liveupdate/init.c    | 33 ++++++++++++++------
>  tools/testing/selftests/liveupdate/vmtest.sh | 26 ++++++++++++---
>  2 files changed, 46 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
> index bcb401295801..45abf45c206c 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c
> @@ -21,6 +21,7 @@
>  #define TEST_BINARY "/test_binary"
>  #define TEST_ARGS "/test_args"
>  #define MAX_TEST_ARGS 32
> +#define CMDLINE_STAGE2 "/cmdline_stage2"
>  
>  static int mount_filesystems(void)
>  {
> @@ -50,21 +51,22 @@ static long kexec_file_load(int kernel_fd, int initrd_fd,
>  		       cmdline, flags);
>  }
>  
> -static int kexec_load(void)
> +/*
> + * Read the kexec'd kernel's command line from CMDLINE_STAGE2 if it exists, or
> + * reuse the current command line otherwise.
> + */
> +static int read_cmdline_stage2(char *cmdline, size_t size)
>  {
> -	char cmdline[COMMAND_LINE_SIZE];
> -	int kernel_fd, initrd_fd, err;
>  	ssize_t len;
>  	int fd;
>  
> -	fd = open("/proc/cmdline", O_RDONLY);
> -	if (fd < 0) {
> -		fprintf(stderr, "INIT: Failed to read /proc/cmdline\n");
> -
> +	fd = open(CMDLINE_STAGE2, O_RDONLY);
> +	if (fd < 0)
> +		fd = open("/proc/cmdline", O_RDONLY);
> +	if (fd < 0)
>  		return -1;
> -	}
>  
> -	len = read(fd, cmdline, sizeof(cmdline) - 1);
> +	len = read(fd, cmdline, size - 1);

Should we only fall back to /proc/cmdline when errno == ENOENT?
Otherwise a real open() failure on CMDLINE_STAGE2 silently boots 
stage 2 with stage 1's command line instead of failing?

Also, to match the truncation fix planned for read_test_args(), let's 
fail if the command line (plus " luo_stage=2") doesn't fit in the buffer
instead of silently truncating it via read()/strncat().

With those addressed:

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
