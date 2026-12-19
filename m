Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638807;
	b=hVlXYtD4ZUQI7QSJDXH0xXPV+pcN/lTT5b54DqvKK6QmcCP+oICUZTQx+gt0xzRKDVBR
	 ysBizedEnehqoQ/oImqSqftvU0v26hW75pHjOTp+xMaggoAyPQL648d7U1y8EgXcm75M0
	 i6GEz/KcJzPy7+ZvrMPC8827v/7nnxS4hubJF3m5a9lkloHxSNfRsPCZE7F+hVILwjLFG
	 gxfm27SJjcMOyVN6qzmTzIprndal7vDu+TCctejCyKPmgeZSyYOYA5JuC905s/t1CJfpI
	 FhdpdQsRu+ZvDxNDW+Boeh/ZV/ifagoGGhxbPj6ffbWaFVjQ5800YLHOPEIfQN70aMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	b=zdHaWKVWtpiB0Q+rVRm3TMOBldOWXywXpf2rc3tfHGMhdrJf12n9H0XOyXykgQurfdS0
	 n54UI5eR1RQX2u9y+jpv2eQXiSkgq4uhRAWf5iIEiIkK9UvnO4gL5hKuteGD1cnj3iarx
	 mzn8dkSriYJSgLV9OKKdExz+D9BF5MdJQtRpw4egNeUcNhONmqP/yaCCB30Ch5zH8bftk
	 gYSTkRvXtiea2ZC4ubl8E6sI8jKobuH+yogo5jioiLi2f0s3LDaG5Yuov4I4EIMOrGdFK
	 5Rs9ywz23LvGCA39UTITnthBzGBzjpLAYUsqsagclw9c9WEQSqKwLvb5D6b5gOS3mig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fb3RREUL;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C21606A334
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 00:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C21606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fb3RREUL
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f048bc09d7so30185ad.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638807; x=1798243607; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=fb3RREULf8LziXUsMRJzazGKPTy6QrtZDcwH3NVsd+6+gEsG1t5nYt0ML4CU4LkJ03
         o2FIRI9QEClvtsnTulGYxe4kg3qvlVMQZqN4AH5Sb4TdQl27NEcWVOyIOESivZUgzW7+
         o56VMQ4g8P4szPIY3GT47q4KTG6veT917AM2lNo8XlGRZXeFeYPbYtgZrOTNyHX/Q4Q1
         Eu4akoxJoqBUXb7sNRk/C01YqQgFRwhzQObLY+RK+XJw9uUnGYQk+bLr5e54ErIyegkA
         39CUsfUSEAuJlAljNN7IX4tiw/4IE2ZXqaJlxGhkRv84OkVPEcVR8tu/w7ficlB+O/Z1
         upzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638807; x=1798243607;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=sMSnAFqA5/tm17P/RIKrgLBT+bXMRCRDulox2pLopkk/wWokl0B09xudUUm1B6kSCi
         /eSUFXSLP4CcwZy7vtiSu1Ex0Y52X7HwhHO6+ShN0yc9kyF2nOMtOcyRAZGXru9u7zdA
         DK5fwIdAKH4+h1nSg7aXVyZt2+qbe4Fhn5zA8y2dCNXAaitSUzmfXo4omh/zcoejSliT
         p1t2MQ3uIMUTeTLPo1SpW12tirom406HAJlJRL20DFgtNhojVQrAt/nJuIGvnE2vWfjH
         SGHDbHI8qjYtwbYED2Z0+GgQ6BWesjKILfMIKJJNmqJI/0yRMRg9+jqjJ+14ItD0Os3x
         XofQ==
X-Forwarded-Encrypted: i=1; AL+hErFgRk3LfH3rp9YkXz3xnSCTp35Blqs8F/NJPVMPZqAc8/Qf2ZoP0NsrcTDICerS9oIala+QYVJLWiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsmbdlK1rTMuPL43XILHHSH38twxaBFEjzOzHS/Fw0XAso1H2d
	DDFmkeS8nIFcGbk4i2k+ywZqJWwrcb09FHQ1/tqL98BmN1NUsDMBkt5EK4Hzvcrfxw==
X-Gm-Gg: AZFdTZcEK/CJ4wm2eBgkPtklCdKhqDiOeUMQQgLp6QARuOMkVuSEIvxgkIeJdJSUH6g
	4KDJNKEfrwVQap1iXJ7jlKXJVCUOtbY9bOc82JXsPOmdg3LIQ8I7vc1SDT2/RHmg9w9GJtDkecf
	0QDwV2T+a2p0RJAJuEG82ipXqsNAJm3hn/P0+Zz685d1vHxZeEbfPuqv54/nAqXkVWRnJmaVeYU
	Jt6/C6GaZnrtXd7fEQ+LF/cfaYbMImY5TfVJm6eFOLrkAeIegFrH+PsX2w7tFtdG1BQuRNccAzB
	1lOfhVqE3N8fgRTHI2LjX8hNsFaHXepQlLQ7z6m0zUTSilF3wbeYkSG1Mj+oh9AFmO1RdcqDO/b
	mJL4JfimuxCMj7YqrMOYEefElXMeDFii/qFz0U/PsEB/w7RbF3UDNaBIebl/qbLluZ/urBR/a/s
	j59E2VC8bzKuClMakRxjrCqcAxRAGf9hbgnZ3zYVQGLLsCH0qUtjt+zJSSS0dc5unIiSAwd8fgu
	ltgVHYNAnCM+R/Jwt5Qy9kaZEdWX25agI25YeBCJ5zymtZ6L2kscFQ6bRvDW85HftD3Zd/5w8zB
	LfN4fkpZ2owsE4dPrnPMkg5XA08pPJF/BQFywJi/cGEiug/05VcH5QLgEq2297edcNSKrihhHkA
	FqulLQ9p2+BAA
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
