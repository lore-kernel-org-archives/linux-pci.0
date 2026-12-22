Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913367;
	b=DkbGEN6pHNGi0W07546uauBh/Tm9cb7udOe6Lr540bcq0B81ISM6KEf6UxAS7mhJuIR9
	 eFcwtLZ2epKhQvJzsNoNaMEI1Z6YzdYa5qVVJOASJnbWBEUm6VAMYpxrGxSbiT+aLpTaf
	 1FIl+ytB34FjpRKEkPhu5YT94hczF2DTk6vWD9qpDQeJdNHG8Ksfl6a/6OqAcsK1wBT81
	 4duwz8GR6n73TYJBoQE1p1AZmaCWGkTx/V3XwpkFawsrqks9SuQDQFBZRH5cD3o/F73Ev
	 2NSMcxBgvd+zHNB8e/v3uCeKSd5/svdciZOz9FgjBymgyKddD2fPivd8ZjCPOre0DHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913367;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DbuuOoS6LrRKTc40LJYNmsnvfGn+86ERrXwoAby9VOo=;
	b=4pAkhwyvrGjdCIV9vabrbt61ji9mN2jlV8Fry3VMk0W1CaMAYcrd/VxOxCx0RfJbkoRm
	 HIgdhi+4j3R8eoAlvH5BeDSFeTIlGq1xKHZtFQ29raKLwE48TR/FH0btiOetIle8+ZG1J
	 t1GWzqL2cjxcIpPF3cxowmPTapCkYBw+y9uEqTz6yi/KX8qQx1fH/5sp3bnTHlAIN/3Ft
	 oMNeevvMrw1vpUQBqCyDMN1VqAnai9f2MECUbj8bG15QP1Bx5KERuYXqKMM3aY1F29c75
	 hoICRsRweCy19aTDidurMuxMNZJGDzc/NWllcTMPQV1U/gnL5QE9YbcIzuwGuwX0zwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjrj1rNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845A1606A68A;
	Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjrj1rNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D95E1F000DA;
	Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913367;
	bh=DbuuOoS6LrRKTc40LJYNmsnvfGn+86ERrXwoAby9VOo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Yjrj1rNt6eU4Ou8PuIJYakbmIsMnba0PfolZg+9W4hk4oZ15go2lOycaiWLGI8cdG
	 Xm2CKY7beCYF3zYphLEVk4yzTDyE6FOE+Ko616nGKtR9Vxj6MSSxnpEWEosg0qnym3
	 mhTOmspoboMzUlAy/Tt930nsTyyuIehutdKse7qeuLS/Ob5XF3S6L7Qu3/UdqvIKn3
	 0lzweJeAfYoeylAdNRrNprGlX1Ss2y8Z9tiEMe0Hp8WX43EwfDPyE8x76EJDZqP/PZ
	 E0BkOYR0+isMnmny8TiOrqKink7w/0cEToQWsAMPm85Fr+lOn0fIAy13ZRHv/erCrJ
	 V99+u7osvmtCw==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 04/27] vfio/pci: Register a file handler with Live
 Update Orchestrator
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-5-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-5-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334515.2593083.15374896852186317914.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=568; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=2ATXtzZjv7Foc9D3a56W2DNA/xEpdtraDntsNanptlg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsI6pqH7FQ2PchTUewBhx0ykMlrb8EvQJSdL
 EPquV3FpqqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CAAKCRC7dyhM23N6
 3vs8D/9b2C4mQIlm7f+svzjmNZuBdw0O0to2AlegvHgZp59MzrmLqCPbTNAXNec6KNyrO7PuFGm
 KAN9zpQ15h1c90nX6DhBahU6WDxoOzrjVBMSZOq+ar+3XnhoYZ8kgQ2fT1XYHyWdzb8EVX6nkLj
 64pNZP0OWT/7XVZdQTnX28tlhiZGVNWyN1MNrfK0HHj1KqTJaZJ/D1+cNuEouP+tcZQYU1hZqsL
 DsOK5Bbk/FSJPLSqizv6QH7CVfm/Wyjs0EqBr9myMpLiRs+dHkGuwVSiZOV0UVQOxpV8Jcm6r7O
 dNmESmYRAROVKaL9/BL8UFHMFvdsZ8mStg/tko1gkpfdohfgqZbHB5MN4QWHHiFBJu+JihFhBwJ
 8ClpRf6ZjMVyaKYuK/r6qeqowseIwpW22TGHgJul1QnpzqipmrTOlwsbQJBS4C0e+xdzbB0XWsS
 i/wyWTGCQpfbq8z4c4KCaRHcEP4MV+bO4zlQ4HaREzSZtH0SLFIGlpIIw4dgGBvJu8ICgKW2lBf
 9W739fowvbNh8kGx3u7shK6WWaMgh4PT1NLqA3a0kLo2TjPKEz2NDb9dkT8z78xhYHGxNZqJS3n
 kLnTtrK6RLHTYM8EcAh3clkZjMDqto9cW72ho16Tub0Qms0I8H3BSgwK1zpZwD+iUkHriVhCobX
 ZDslYLbU3e5iSBQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 02 Nov 2026 07:36:33 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Register a live update file handler for vfio-pci device files. Add stub
> implementations of all required callbacks so that registration does not
> fail. Register it with both live update framework and PCI subsystem.
> 
> This file handler will be extended in subsequent commits to enable a
> device bound to vfio-pci to run without interruption while the host is
> going through a kexec Live Update.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

