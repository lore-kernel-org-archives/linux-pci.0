Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339818;
	b=mvtDplNWxG1M1ijTrAg0UC/akA4djflfhXh3SlLY7NllRlEoQLvCg8FcBLkvVmzbSdnV
	 UUj8i6TE058L5zZT3V/uO3gLjanl1ZJ7l0We3CAUNnfI5GuCLBWWX4mBNyGhTdeSjoi3a
	 8R97x51NXGTmP/SSTRv3oft9QEHsaY5nW4uK6b7RgrLRcMauCipzYewzh+2lFsb1tAfDM
	 eKJrfbupT1J67xd9vV1lN5YU9Thymwvdae3MvdQt61IRKNL8A7PnTjINkwDnWAhxKZb5w
	 WjJehkB/SXSq1suHI8iPNP+AyoUoH2VsjtwVb2LPexrcKaiIqHO5mF8OjYH3C4/Q3DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7SUjOtaVgKedKBUnyIrd62Eey75cyrNnh50grInjJTg=;
	b=sX8RaUUJWhacZNAtMwnJtlrg1EbLK51JLG0W2Cvu1vX8SMQREv/b9t1yy3UWwzbW8aLs
	 5YCnEPP9DLevfT4vsik1sgjW8yY3alMoNNluG5ttZVHCyXP0oHPXazhzW+b9Wnxd9gPzJ
	 b2inY5GsTOx/BndjlH2VK0pb15qL8tesJ9EBQHtkKKdxBhiR4XubpqYfWThvChaAB/OX0
	 608sLhbafRdfZCUpWHwNnYC92sEiu00IDEXl9MQo3Ew5GvqY6gDMWjSEO4XJn+7w+ZLWf
	 DYaPc5nVLN6s5UcML+RN+UfNDZJuHwCgvq+HiCaOof3wvODHrQerMkT2nIBhYA1C9yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIHufsmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B591606A31D;
	Tue, 15 Dec 2026 13:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIHufsmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879E51F00936;
	Tue, 15 Dec 2026 13:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339818;
	bh=7SUjOtaVgKedKBUnyIrd62Eey75cyrNnh50grInjJTg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iIHufsmY0DbwiBbRR0guODFm+IQKNdfbXoQVpLpFb38E9j7yF+VkdqvT7ScPbCgUg
	 tNj1pEErQJIMVtJU5F2Vn0Xv0V2sIHmkQVg6PohUqwzDhIbacOneksSNlykEm53Ka2
	 BjydjFG7tkxMS1rgEO6e1zBqkZJH+Y3gqYUF2uD7xSGzPqQnWtzhwf6KgHlmn4OoCc
	 cPanJRrmcNxwsn4HDkcYTAQSsx00V2LYG+7zEpeJC/q8YjYxoPBKCJCPe4iCYUhiku
	 6NzVRSj/X3B7rDyZyXQf7tVug4F8VarPH6cuBgU4c6cPegJV1ndmrA+QftG7QP3EIG
	 YgExufaoKszng==
Date: Tue, 15 Dec 2026 18:33:31 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v3 1/2] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
Message-ID: <ayE54tcqIJMg1PUC@debian>
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
 <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
 <sashiko-outbox-254409@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-254409@kernel.org>

On Mon, Dec 07, 2026 at 03:56:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] PCI: qcom: pm_runtime_force_suspend/resume misuse skips resume
>   in reset

I guess this can be fixed with pm_runtime_put_sync_suspend() and
pm_runtime_resume_and_get(). But when there are active children during suspend,
then these APIs will return -EBUSY.

> - [High] PCI: qcom: concurrent unpowered ECAM access during firmware
>   reset

THis one is a known issue and can be ignored as this has to be fixed separately.

> - [High] PCI: qcom: unmasked MSI IRQs can access powered-off DBI during
>   reset

You need to mask MSIs in this path as like qcom_pcie_shutdown().

- Mani

-- 
மணிவண்ணன் சதாசிவம்
