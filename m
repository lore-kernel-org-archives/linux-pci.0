Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514381;
	b=MPWpiNhZSsBOet3daNDdxXgiuWGfYpIBOBU78qDzP5IVt2gAcS5WKNITh81g2j5bOI/A
	 ijQTl42xd+RclOHK4PdR8lp3rhseGeXxT/0OKT5DyakOtUg/s4Vvt5P3AyNIWv1Rpf9BG
	 8HG/KYhm4wD+w2S8MQQhwziSYilDN2f4PlAuMG+wjMFC0XRKR1KJniq62RJgSuW0QV5RA
	 60DFkBHTUNeYX6oVzRjByqoXMzaBx03TnCsCsf78XO++Doii8D8xlz8y9s+EErwtisORu
	 LlMN5bkXk6UURL3+O8XlcqWeEI27TQZIA+0G1/woi0B5739KYO9/KJ39ffhE86z3O4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514381;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZkJ0ZvtDJarmrvUtyhaHBrgX5voMYyTqXvYfB8qqBY8=;
	b=tDoxDNnWM5EKQhCjeUBOXJDLwSoIKcVNJ87faaGryftrNbeByVnM2Rb5NsHthDe4Snb2
	 qclSuR23nDn37ZKLk4ef0neGRk/aoU8RtBrM0xwZS3z7ZH1aJ+MMqgp06JIe0M2e3AFob
	 xdyOBm47CD3rf0uoQVUiDE/dwehKC5M3ytdVJ8hGZX3QHaJiNUl46DlUzxcZkZi3cnMLU
	 ikGRfj58m+zniVdWoAIMqHIguqzzUM1B3M2/EME4DkoCSfUi4hCghfhX/9weRecUxLk7J
	 q1EP/mNKIuvD0jr3DYRCILs2iHbzabJ6xy1M/XG8aKsGQ4mC+Bz6EvtohdgAU1EX83A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSh6PGiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD81606A31F
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 23:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSh6PGiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E971F0092B;
	Sat,  5 Dec 2026 23:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514381;
	bh=ZkJ0ZvtDJarmrvUtyhaHBrgX5voMYyTqXvYfB8qqBY8=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OSh6PGiH9Z0twUyaxjYjCwFMqtOi+jToxi9rK+gNFbfSxuGV0tFO1r9hVdR01DkJe
	 1IZE0vQ8bKA2T1pu0lcoGzTJBgsvObY/Z3wCg9HAUgvl6I8YlwR4UlZOL3GgkbUhfW
	 VZcZv8JQDMSQSs15mm7D5VrwDAb4l96HDiadgMlQbcMHgs3+zBjUWGyzNegJd2glZA
	 Jm217xfughiBi2X11P8R3cuVv9IiYZ05wTJS6/M4VPdtyGo+u4he3Y5mkMFt9BySvX
	 nCaLwDgaMKHqS02q4dpw0Lu5458Pcj88l6QkrOdykltf+Mq4V2m5h5RmPwhng2bRmr
	 c+vBVvBsExpWA==
Date: Sat, 5 Dec 2026 17:46:20 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2 2/3] PCI: Better document pcim_enable_device()
Message-ID: <20261205234620.GA1165766@bhelgaas>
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
In-Reply-To: <20261203125328.2421736-5-phasta@kernel.org>

On Thu, Dec 03, 2026 at 01:53:29PM +0100, Philipp Stanner wrote:
> pcim_enable_device() enables a PCI device and registers a devres action
> which will automatically disable the device on driver detach. Users
> should only use it if they want to fully rely on automatic resource
> management.
> 
> Unfortunately, users often get the function's purpose wrong and
> intermingle it with manual calls to pci_disable_device() et al.
> 
> Better document what pcim_enable_device() is intended for and when it
> should be used.
> 
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> ---
>  drivers/pci/devres.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/devres.c b/drivers/pci/devres.c
> index 48451581516a..3e49017bb717 100644
> --- a/drivers/pci/devres.c
> +++ b/drivers/pci/devres.c
> @@ -365,7 +365,11 @@ static void pcim_disable_device(void *pdev_raw)
>   * Returns: 0 on success, negative error code on failure.
>   *
>   * Managed pci_enable_device(). Device will automatically be disabled on
> - * driver detach.
> + * driver detach. You should only use this function in probe(), not in, e.g.,
> + * resume().

Can we add something here to raise the question of why .resume()
functions are calling pci_enable_device() at all, since the PCI core
should take care of details like that automatically for generic power
management?

E.g.,

  You should only use this function in probe().  It should not be used
  in places like .resume() (for generic power management, the PCI core
  takes care of this sort of thing already).

Do patches 2/3 and 3/3 resolve the questions sashiko raised on 1/3?

> + * If you need manual enabling and disabling, use pci_enable_device() paired
> + * with pci_disable_device(). Do not mix them with pcim_enable_device().
>   */
>  int pcim_enable_device(struct pci_dev *pdev)
>  {
> -- 
> 2.56.0
> 
