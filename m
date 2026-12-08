Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770370;
	b=rDvff+MMXr7ktmWWimWROFqTKHiYvBx8M+c/Dk9nW97m/kpu+ixaldK7k/K9PYgo8/Hl
	 A1ONcL7uFM9/OcNtT7TvtOGr8yxqJxI9e2b6O4P6w56VYkh4o1CV7PfusSL199Fx5DQpb
	 uAP/EgPMwetbGLlxdPwzPq428z3YuXBv1Cx0NUEVvwhWYKWlYncRdJiOlHmVpnseaISX+
	 3Zy2mv9BDZz485/bGXSvAnWOxialYBmgRvLpVyVYDARIyG8Pl2Swo2Cdt2kmikims/Ef4
	 GEcb0XEILuj3gV8/7OIhZZe0G+WbHklpClzPm0XtKWHMNnSM9Vij4iFNqa3cw6o5mSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770370;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mJ7QStiIJEWEQabxSwHP5Ju+eo8TrBuYG2q8SqII1lI=;
	b=KE9FaSdeXnRnD56P7WdwkuYTb/iamkeBAxUXuk5nlwb1OWilcDpF4k+f0W3U2Epeyqc1
	 d6BIPssDLA+Wpb4Mg2pqkmz0YS3l3MviIdK3nWY/RHsyVBUbcH/4Y5uhvrxmEsXdh1QEi
	 rXz6KPNQK4jcFyoABQ1pTztWF5eWw66vT93UJyCm2T4dYIWkHeMS6vDQUmjploBYzDnIx
	 dw8Z/R6TBLZCWbMxWc133ZjnkLbOi8uXFvM96FEEUk8+0HWbUsqLAoL9lIOwkbOWL21Qw
	 2dQTCdSigyhmYM/NjR/Ed3TEfVyK3c28Kvg9+5I72xhTKEdd2aCTiSY1PRVT11oEHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jdiklz0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87642606A31D;
	Tue,  8 Dec 2026 22:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jdiklz0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1CE1F0092B;
	Tue,  8 Dec 2026 22:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770370;
	bh=mJ7QStiIJEWEQabxSwHP5Ju+eo8TrBuYG2q8SqII1lI=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Jdiklz0kKLLwi11ztJA/4cE5Hjm3VxUjSmBva3HmzIa8FwEsgY1WvhHNyfJoz191m
	 NVx60s5WIT+jikQoqWZSN8UPWDoLUjRjMR6NIbMBukD+38Dqsrd541YcVYdPDB6ul9
	 EZ7YcvCvtgeVKrEZKUHULdmthOYlwva7fNUUuG/8G16ViP0atw5D8lrnXxaGHN4JEO
	 1/MJ7LOiGmFeuW8gz0aSEJd2gpnvalwh/CjXyH2+KGlL7+z1IMFAngfQs2okICHHLr
	 BjUWjRdIBTvPz/29gnXznOeBV0ydn/z/XPEgT3acf0C7yFy5YhjiDejdec73lKSNC7
	 gYHv7Iry8As0A==
Date: Tue, 8 Dec 2026 16:52:49 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Matthew Wood <thepacketgeek@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, kbusch@kernel.org,
	Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org,
	Nikita Vetoshkin <nikita.vetoshkin@gmail.com>
Subject: Re: [PATCH v2 1/5] PCI: Add disconnected device checks to user
 config reads
Message-ID: <20261208225249.GA1605303@bhelgaas>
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
In-Reply-To: <20261029192032.1325629-2-thepacketgeek@gmail.com>

On Thu, Oct 29, 2026 at 12:20:25PM -0700, Matthew Wood wrote:
> Since commit 4b1038834739 ("PCI: Don't attempt config access to
> disconnected devices") the kernel config read accessors skip devices
> marked disconnected, returning PCIBIOS_DEVICE_NOT_FOUND and ~0 data.
> The user config read accessors still issue the read, and if the host
> bridge completes it with ~0 data and no error, they report success.
> 
> Check pci_dev_is_disconnected() in pci_user_read_config_*() as well,
> failing with -ENODEV and ~0 data. Do the check after waiting for any
> pci_cfg_access_lock() holder so a reader blocked behind a reset also
> sees a device that was disconnected while it waited.
> 
> This prepares for converting sysfs attributes from the kernel
> accessors to the user accessors so they keep skipping disconnected
> devices.
> 
> On a disconnected device, existing callers of the user read accessors
> now behave as follows:
> 
>   - The sysfs "config" file and /proc/bus/pci ignore the return value
>     and return the same ~0 data as before
>   - pciconfig_read() fails with -EIO
>   - VPD reads and VFIO config reads fail with -ENODEV instead of
>     returning ~0 data
>   - VPD writes fail with -ENODEV instead of timing out with a
>     "firmware bug" warning
>   - VFIO writes to PCI_COMMAND fail with -ENODEV, since VFIO reads the
>     current value first
> 
> Signed-off-by: Matthew Wood <thepacketgeek@gmail.com>
> Tested-by: Nikita Vetoshkin <nikita.vetoshkin@gmail.com>
> ---
>  drivers/pci/access.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/access.c b/drivers/pci/access.c
> index b123da16b63b..18a206bb2a94 100644
> --- a/drivers/pci/access.c
> +++ b/drivers/pci/access.c
> @@ -237,8 +237,11 @@ int pci_user_read_config_##size						\
>  	raw_spin_lock_irq(&pci_lock);					\
>  	if (unlikely(dev->block_cfg_access))				\
>  		pci_wait_cfg(dev);					\
> -	ret = dev->bus->ops->read(dev->bus, dev->devfn,			\
> -				  pos, sizeof(type), &data);		\
> +	if (pci_dev_is_disconnected(dev))				\
> +		ret = PCIBIOS_DEVICE_NOT_FOUND;				\
> +	else								\
> +		ret = dev->bus->ops->read(dev->bus, dev->devfn,		\
> +					  pos, sizeof(type), &data);	\

pci_dev_is_disconnected() is always racy, so I assume this is mostly
an optimization, and nothing blows up if this config read races with
another thread that sets dev->error_state to
pci_channel_io_perm_failure, which will cause
pci_dev_is_disconnected() to become true?

I think it's OK if winning the race means we return ~0 data with a
success return value, and future reads *after* dev->error_state is set
will return ~0 data and -ENODEV.

>  	raw_spin_unlock_irq(&pci_lock);					\
>  	if (ret)							\
>  		PCI_SET_ERROR_RESPONSE(val);				\
> -- 
> 2.53.0-Meta
> 
