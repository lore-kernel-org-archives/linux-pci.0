Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849583;
	b=4c8aULBN3jJWtzhV21DUh+3+4YxV1XuMVZKGkrrdJZMbFmBlqDfEObDxt1lMwH9vOZiL
	 jBjEwP4fyp8vdGJ5gIpTE1fLsq+YBJHnpsv5sO5b46WyHg6F3CTPxQn94L8ZxGmEfH12q
	 JbNtE0KsT36vhqDujui0IDnbQMPOUy08ueLQBcHFw1ofgN+it6cBop1Ee9HyaUOs6N7wU
	 fMUxQVnfc81qYZcdXVplwhuxe2CeBjeXf+TzH2Hopuk5+/9sZMW+31RtO0hPMhTWzvRyv
	 ltyrRn+WOLvwRaChW6l0BnmkaP4+fkHHNdT7ckRTWfNXudK5pP7bC+K/VEeL7YU7umg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KQMmtzMeBZqkzlqJRpSQlKeHXYyDizUzHHHvzhHqdBg=;
	b=k+ROJHprZ0HOBqGLGt1z4Mzewvt0KmxEI6hEAckeVVraUsq9l8mOI477+sOg4XTry5zO
	 GvxJYq9pmixyKEQzkGYzxth+PYdd9ZoZk8poGNCAWUFSVs7M7S9k+zfQekLaGr6xEIfng
	 yUgYLINuoQHwHOWn6hS03vmEancw7aFDnO1eaYXc3uziTO/QUePDbLD5Pd72+uP3OUZXH
	 7u8w47/a6H1f3TA44CZUeIfawsFY8qnqKBt4f5OOO6cXQ9Obb8FAjCrjFqS7YABICItQK
	 WHvBYFs1IYD6e/Xg7BcpuYf6nfY6mRwzcmYoHXZZ7byCFYR3h2G8RrWkGHe1qW6ehhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giv4yEjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9052D606A68E
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 20:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giv4yEjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8D31F00936;
	Wed,  9 Dec 2026 20:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849583;
	bh=KQMmtzMeBZqkzlqJRpSQlKeHXYyDizUzHHHvzhHqdBg=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=giv4yEjhlzM//RZBT6FDP7ZIPbrxji/bV0wshj/xStQ8M2LY8lwuLw0q1tJ/KXPy8
	 +5Fx+xhl5INtG2Qcro9+E8/SkCfiRoOyD7W1tWtfk59umZhNOjDJVcAu7TIXuyGwx+
	 u2bMjmccNKHzAGjVq9H2ShmmI8/Z3D91IjWtHvk8mOAw2VLO4el8EHruNrolZlCPYF
	 +BFU5HTDBHws2ABJDdbqYwfupME20EMq3R2/AR2haYs4u8XMN5FVyOVwRptZtHBrly
	 TB15RHprFKmKxsDsyX/v5Hm9+nf12KwPaTNsJO49TlRM0tpSu3V+62YKc57yGrBv46
	 NgLOPy//aShoQ==
Date: Wed, 9 Dec 2026 14:53:01 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <mjg59@srcf.ucam.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-pci@vger.kernel.org
Subject: Re: [PATCH] PCI/sysfs: Move lockdown check to pci_write_legacy_io()
Message-ID: <20261209205301.GA1675379@bhelgaas>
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
In-Reply-To: <20261209190745.3877408-1-kwilczynski@kernel.org>

On Wed, Dec 09, 2026 at 07:07:45PM +0000, Krzysztof Wilczyński wrote:
> Currently, pci_write_legacy_io() lacks the security_locked_down() check,
> so writes to legacy I/O ports would succeed even while the kernel is
> locked down.
> 
> Commit dc76258d0132 ("PCI/sysfs: Fix out-of-bounds read in
> pci_write_legacy_io()") changed the context lines around the first hunk
> of the patch for commit 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to
> legacy I/O and memory handlers").  Each hunk then applied with fuzz to
> the next function:
> 
>   - the hunk for pci_write_legacy_io() applied to pci_mmap_legacy_mem(),
>   - the hunk for pci_mmap_legacy_mem() applied to pci_mmap_legacy_io(),
>   - the hunk for pci_mmap_legacy_io() applied to __pci_legacy_is_visible().
> 
> While the kernel is locked down, __pci_legacy_is_visible() returns
> -EPERM as umode_t (0xffff) before pci_legacy_has_sparse() runs.  The
> sysfs clears SYSFS_GROUP_INVISIBLE (020000) to produce 0157777, warns
> for each legacy attribute:
> 
>   Attribute legacy_io: Invalid permissions 0157777
> 
> and masks the mode to 0664 instead of 0600 for all four legacy
> attributes, so all users can read legacy I/O ports through the
> legacy_io and legacy_io_sparse.
> 
> This, move the security_locked_down() check from __pci_legacy_is_visible()
> to pci_write_legacy_io() so writes to legacy I/O ports fail while the
> kernel is locked down and sysfs creates only the applicable legacy
> attributes with mode 0600.
> 
> Fixes: 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to legacy I/O and memory handlers")
> Reported-by: Jiri Slaby <jirislaby@kernel.org>
> Closes: https://lore.kernel.org/all/8a8fc5b8-cccf-4849-a0f4-b7878f1de511@kernel.org/
> Signed-off-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
> Cc: stable@vger.kernel.org

Applied to pci/for-linus for v7.4, thank you!  Sorry I didn't notice
the bad merge and fix it sooner.

> ---
>  drivers/pci/pci-sysfs.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
> index 6669e9ad5bd3..d337b9649f87 100644
> --- a/drivers/pci/pci-sysfs.c
> +++ b/drivers/pci/pci-sysfs.c
> @@ -954,6 +954,11 @@ static ssize_t pci_write_legacy_io(struct file *filp, struct kobject *kobj,
>  {
>  	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
>  	u32 val;
> +	int ret;
> +
> +	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
> +	if (ret)
> +		return ret;
>  
>  	/* Only support 1, 2 or 4 byte accesses. */
>  	switch (count) {
> @@ -1035,11 +1040,6 @@ static inline umode_t __pci_legacy_is_visible(struct kobject *kobj,
>  					      bool sparse)
>  {
>  	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
> -	int ret;
> -
> -	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
> -	if (ret)
> -		return ret;
>  
>  	if (pci_legacy_has_sparse(bus, type) != sparse)
>  		return 0;
> -- 
> 2.56.1
> 
