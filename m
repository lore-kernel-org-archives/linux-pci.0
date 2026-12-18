Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573631;
	b=UfmQHHUm4dngfKnzYmX7V3FBFedqBE3Xey0Gjbbb+lq9tgGSpZbZBQBK1I/ITTnnCbbi
	 4kl3k+5V1I7OlnVnAyvwqyXzuQyAFAbrNZhRVrYykZVhxGpf2DH1qZjNO1RfngAdZnppd
	 9EWJl+oJQqwmN5c5nO1Mo1be/nMsQHbnSgynwxtalkGXI9SbH1ESvRQAPRu3ytWLAmDKi
	 mvVFayjBQ2t0X0udb9aJOTUXkIKmc8PdrVYSKyMWmAu6B4yNV3BOF1MrDe1Xp5mvry4E8
	 oR4CbuVZoWZj9uLubPdI+foFcHU7sdp2NnARAjr3PfUMVQcrJKaH+qS1TwINl/6y/pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
	b=V01ul2NNK5i5qMR4OW6Qxe2Q1ApRUoMjxPTNtDLcDLsl03+40PNrRhSf57fVOFnnt72s
	 Y7TDxKI2L8OBKM9Das1aIx/mvmOvmKagBrra4wxamfKZV+5Z+P9vyu+vYRQ/Y97f+eHR/
	 PUWeRD2U0PtXdtgcK/HRBuCaibTt1nYaR4AS6cVNA60ePFJkjhJ9RZ5Ac+tJVOwp5Qntd
	 IIs4YBqUZGRcfVBboz88d9Z/ZfWS34k6akmhQc2Jip+qvWEod4QymoClYY+hqGEyj3Y6f
	 u06NBwnYop1y+6MSboL1ccMGbJ8nuwR36XHNmuxuTQ0x6bpGX61n93h1eQz6+JMT9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIFH91Il;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C46606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C46606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIFH91Il
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f429e7f22eso36925ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 22:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573630; x=1798178430; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=LIFH91IlybynLsPg7aoJ/9yGf/YorMWlDjsaUfMRxayMpombCy6e2+M6hLCHjs6/md
         +vUJ6Gj//AmDiaUyEdaV4D8D2ydikbcMPZ32OeyS3RhTSWC+uSzswAk1V9zz7VooSECE
         PBRxoUBkDPjDakIFyCbOefQMoKYNFtwFevwLmNOK13fm9Zbo4lYUgREKeSgEKrfNl8f9
         AsYh6Z6jho2UObrOBkSjcxtzAYjjqlnWTgww6+Wun43q0HbYyMzFekOF/j1gN+HVYLGI
         AfkTffPfJ9FDRYq7P/tZEfcEDdNpD7uyWFHiuAGdEk6wu/WwGixXBw/xks+oAPs6HLb7
         P84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573630; x=1798178430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=aLI16VklXfJ1enkC3HAhVRhuWaQW3qquiDw8jb3qe1vTom0f00ZcDFgfkegUS38yjL
         iaOZfPdNQf4pYT53Ak8bb/ludQgzlzfCTCRgQxKjPQttxGJfvgGUv4mjqUIndl34LVYK
         wUHQ/eAiFx5jp1kLeXNe3spKGL7tjJaKXkw8gmq/I1ngIsUrSoYfylAf3WGQjh0egyTn
         JGoqv5Gu+bZDS66D19SypaEF5gC4ob/jkWf1+6qKJaSUW5eX/6b99P7poFrsMBzY+jeb
         JYjWYbZq2eB5t/CcbvPaFnVbMYTZJqSgoi4kMcUisKWDS9FDYs9dh0mzbYxuYcXB2ix7
         ++ZA==
X-Forwarded-Encrypted: i=1; AL+hErGuFm9KNqeGu1esm/my3E9qx7BDVsLX70LDWlpVQHjrinZRY6BN7cbZw8003TfPVIUfxGCAV4DMXVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKedUmP2JF6+3KqTXUJ6roAQQze//97XfTuuFdNxF4qdhy8qDL
	7WtS3XRuTWoy9M433TUw3iCKwQEdj7wKuQIB+PTjiJ4NdO/70Cv3nhehsj6/0ULs3A==
X-Gm-Gg: AZFdTZd7g7QuCN+DTdIdmTnrjgU9LguWN8P6Yv0b3iUsRuwOEHOIGqc4Tz4VEvXk05z
	/m2TMqOXBnvlN0+hwOZZ29bBjPzGiYGOcj8jRc7G4v18EcrzjCKlR4JXxL5ZDE5JEkylh1WdMAu
	kiIA/5k4iw9WtURE5DbJybvcw5Y4boftxHjJym7J5nOzylzeSklks0OWoUQR3TFSTB8WJmxy7om
	MftoPe2kjwt9Boe7dGwuJyVNUT2RN19mN71EAWl5C4ZnyU9f1or8KlR++QiDxug2391WZo/Bbgy
	KMyVlD3I0Vc7LEbTiajLQwRUMjs8cVQFHUWXFhaZhnPCAfiSXZplOXbKjvcjZVe19ecSvBDtwoS
	vSPgLe5mrj4+37NU3Sj2KYRbGWtX5UgPsO9BbHAi3Kny/cVC9RASqM8vlEP00P0hQeOTSFqgUUE
	zzBoR3B5bHMynoQCpYAN7RzFX/zsBbIrVsPEg76EEO62A+roUy2eE8raNVsfQY7V3yM59+8ZhTD
	rF6tDrxc42FCMZfRP9SqaQPq59W1l9Hsg1gKHMCvFxjGbwgBjSatfBD8QbimMoutX0GbB9gXeQv
	ZVKQeyC02wkaNRrIasuoqJhn/2ZsqKtC1OtlxwuJfgLigLpBZpGvlq5cf01/enMjMayUoey5KpI
	XDwBjWRij1JvN
X-Received: by 2002:a17:903:120b:b0:2f1:b846:7bf with SMTP id d9443c01a7336-2f568a45fb5mr1679455ad.25.1797573629638;
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm86569635ad.16.2026.12.17.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Date: Fri, 18 Dec 2026 06:00:21 +0000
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
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in
 vmtest.sh
Message-ID: <ayTL9dJHjI2yjp4f@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:26PM +0000, David Matlack wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
