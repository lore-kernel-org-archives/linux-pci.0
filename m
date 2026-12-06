Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598409;
	b=ej/oM0PFqhfQ6Nr/9zcp1+y9eWhhBU9CDg8q+EZAiZBDuBTSotqYGHlx+OSKnHvb5Toi
	 gJZlH4V6PECHMGrLxD3pQVz7u8LWJ6qKMJcdmrruL0M6aDOo9muUxK/ayxeHXgIeTPvjw
	 rT/L/HcbZ4B7beQY+3GEHz6MLOTIZidAzGLhFuKg2bi6uRJxw9aPX9D1xdRRoUB4ZzdjU
	 tbcHs3wTmOK3EwytRodE4V5g45jNZYgalFyMxhkHSxBiwzl8fTr1LGClFEzb09k/XUr68
	 +quSydxLMH7xwW2gZ7NhEQemQLRpTMr/yZ02dTQdhUZvEl8NNcJGaxkPjcJmj25IOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6mygNfF97J0zTC0y6499cwX94itIy2v0erDHwd+hZVg=;
	b=2q54fYn5K7cUO33H4zqEQ+wlfVENKkZort2iP/HXfZC8pisv010fGYweCV98MPQs9qAd
	 /mD4Rkwgl/k7bfbfTU6aSfNECedkROvf8V6GfEmkTpvpT28fvy6tD2CbCtaBHyu8C0WRV
	 eH/BjiYWK4sBp+tWypHWcLAkjBV61mZ021G7n2Yg8jNR95nTOmJQtRDTghQ0I5bZCYbnU
	 v3TWoYoJ8MUvWJ53sYYDYFtgErCXkT6ND1dDdtzn2fDal/Eq10HChOWsTqylBePhKsbaD
	 zCbOxKbon0NCExPwjDJaJ28p/FlLcZSa0blhxqN/EvpcqKYXqUOvrTnP8BrE1FsIh3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME9nEJCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CAA606A324;
	Sun,  6 Dec 2026 23:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME9nEJCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AA011F0092B;
	Sun,  6 Dec 2026 23:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598408;
	bh=6mygNfF97J0zTC0y6499cwX94itIy2v0erDHwd+hZVg=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=ME9nEJCiEzvLDo6Qpi+A/lfukQvxSRhNeC64Ue3vKBIcLar+dQo4xk5D6ugcMli5j
	 9SeVweWfz+E7heRouHhxI+wOCFx/jCvA/YWyfPM0OXiukm95R4inekX/Dv/KuPNs8V
	 fd91w4xfqmowEmFfnwukC17qkZlz0ft/FdNcoTr/XzeROLSzUp/Wnz6wWSQvdg1MLe
	 YyXkPRXIjFco+pfSfK0l1Z0oAyBKwQ7AaLD/hjKFie8hq3gZgczuEb5sV8/CPdU4GQ
	 1S3tCGzhB5P+oD8JzwsytIe5DdsLbw4wEoBUgtKlVFiHOxXxdOLTvaQoDG7wGFyPmO
	 yjRAO6OrNhaOA==
Date: Sun, 6 Dec 2026 17:06:47 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI/VGA: Serialize per-file resource counters and
 target publication
Message-ID: <20261206230647.GA1285005@bhelgaas>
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
In-Reply-To: <20261206161608.55780-1-zhaogongyi@bytedance.com>

On Mon, Dec 07, 2026 at 12:16:08AM +0800, Zhao Gongyi wrote:
> Concurrent unlocks on the same file can both pass the zero check and
> underflow a resource counter. On close, vga_arb_release() can then loop
> over the inflated count with interrupts disabled. Syzkaller reported an
> RCU stall in this loop:

I think this underflow is on "io_cnt" or "mem_cnt" in vga_arb_write(),
right?  Comments there refer to "client"; would it be accurate to use
the following for the first sentence above as an aid to reviewers?

  In vga_arb_write(), concurrent 'unlock' on the same client can both
  pass the zero check and underflow io_cnt or mem_cnt. 

>   __sanitizer_cov_trace_pc+0xc/0x70
>   vga_arb_release+0x1a2/0x330
> 
> Use priv->lock to serialize counter updates, including the zero checks
> and decrements in unlock. Drop vga_user_lock after unlinking the file,
> since final release has exclusive access to its counters.
> 
> Initialize the card slot and publish priv->target under the same lock
> so slot initialization cannot race with counter updates. Keep the old
> target if the card table is full. In unlock, read the target and find
> its slot in the same critical section as the counter update. Take a
> target snapshot under priv->lock for read, lock, trylock and decodes.
> Keep the VGA arbiter calls outside the per-file lock.
> 
> Fixes: deb2d2ecd43d ("PCI/GPU: implement VGA arbitration on Linux")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
> ---
> Changes in v2:
> - Register the card slot under priv->lock before publishing the target.
> - Use priv->lock for target snapshots and the unlock slot lookup.
> 
> v1: https://lore.kernel.org/r/20261205131649.84007-1-zhaogongyi@bytedance.com
> v1 review: https://lore.kernel.org/r/sashiko-outbox-251576@kernel.org
> 
> Testing on fe6ff8d5d675: the RCU stall was observed in 4/4 baseline runs
> and 0/4 runs with v2.
> 
>  drivers/pci/vgaarb.c | 47 ++++++++++++++++++++++++++++++++++----------
>  1 file changed, 37 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
> index 3e58b2c05c8546cacc00ba8b881f625c195e0c83..b2beba560fe1a52cad1ce551037c2ebd12013212 100644
> --- a/drivers/pci/vgaarb.c
> +++ b/drivers/pci/vgaarb.c
> @@ -1085,11 +1085,14 @@ static ssize_t vga_arb_read(struct file *file, char __user *buf,
>  	if (lbuf == NULL)
>  		return -ENOMEM;
>  
> +	/* Snapshot the target before taking vga_lock. */
> +	spin_lock_irqsave(&priv->lock, flags);
> +	pdev = priv->target;
> +	spin_unlock_irqrestore(&priv->lock, flags);
> +
>  	/* Protect vga_list */
>  	spin_lock_irqsave(&vga_lock, flags);
>  
> -	/* If we are targeting the default, use it */
> -	pdev = priv->target;
>  	if (pdev == NULL || pdev == PCI_INVALID_CARD) {
>  		spin_unlock_irqrestore(&vga_lock, flags);
>  		len = sprintf(lbuf, "invalid");
> @@ -1140,6 +1143,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  	struct vga_arb_private *priv = file->private_data;
>  	struct vga_arb_user_card *uc = NULL;
>  	struct pci_dev *pdev;
> +	unsigned long flags;
>  
>  	unsigned int io_state;
>  
> @@ -1172,8 +1176,11 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  			goto done;
>  		}
>  
> +		spin_lock_irqsave(&priv->lock, flags);
>  		pdev = priv->target;
> -		if (priv->target == NULL) {
> +		spin_unlock_irqrestore(&priv->lock, flags);
> +
> +		if (!pdev) {
>  			ret_val = -ENODEV;
>  			goto done;
>  		}
> @@ -1185,6 +1192,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  		}
>  
>  		/* Update the client's locks lists */
> +		spin_lock_irqsave(&priv->lock, flags);
>  		for (i = 0; i < MAX_USER_CARDS; i++) {
>  			if (priv->cards[i].pdev == pdev) {
>  				if (io_state & VGA_RSRC_LEGACY_IO)
> @@ -1194,6 +1202,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  				break;
>  			}
>  		}
> +		spin_unlock_irqrestore(&priv->lock, flags);
>  
>  		ret_val = count;
>  		goto done;
> @@ -1219,8 +1228,10 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  			  */
>  		}
>  
> +		spin_lock_irqsave(&priv->lock, flags);
>  		pdev = priv->target;
> -		if (priv->target == NULL) {
> +		if (!pdev) {
> +			spin_unlock_irqrestore(&priv->lock, flags);
>  			ret_val = -ENODEV;
>  			goto done;
>  		}
> @@ -1230,26 +1241,30 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  		}
>  
>  		if (!uc) {
> +			spin_unlock_irqrestore(&priv->lock, flags);
>  			ret_val = -EINVAL;
>  			goto done;
>  		}
>  
>  		if (io_state & VGA_RSRC_LEGACY_IO && uc->io_cnt == 0) {
> +			spin_unlock_irqrestore(&priv->lock, flags);
>  			ret_val = -EINVAL;
>  			goto done;
>  		}
>  
>  		if (io_state & VGA_RSRC_LEGACY_MEM && uc->mem_cnt == 0) {
> +			spin_unlock_irqrestore(&priv->lock, flags);
>  			ret_val = -EINVAL;
>  			goto done;
>  		}
>  
> -		vga_put(pdev, io_state);
> -
>  		if (io_state & VGA_RSRC_LEGACY_IO)
>  			uc->io_cnt--;
>  		if (io_state & VGA_RSRC_LEGACY_MEM)
>  			uc->mem_cnt--;
> +		spin_unlock_irqrestore(&priv->lock, flags);
> +
> +		vga_put(pdev, io_state);
>  
>  		ret_val = count;
>  		goto done;
> @@ -1270,14 +1285,18 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  		   }
>  		 */
>  
> +		spin_lock_irqsave(&priv->lock, flags);
>  		pdev = priv->target;
> -		if (priv->target == NULL) {
> +		spin_unlock_irqrestore(&priv->lock, flags);
> +
> +		if (!pdev) {
>  			ret_val = -ENODEV;
>  			goto done;
>  		}
>  
>  		if (vga_tryget(pdev, io_state)) {
>  			/* Update the client's locks lists... */
> +			spin_lock_irqsave(&priv->lock, flags);
>  			for (i = 0; i < MAX_USER_CARDS; i++) {
>  				if (priv->cards[i].pdev == pdev) {
>  					if (io_state & VGA_RSRC_LEGACY_IO)
> @@ -1287,6 +1306,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  					break;
>  				}
>  			}
> +			spin_unlock_irqrestore(&priv->lock, flags);
>  			ret_val = count;
>  			goto done;
>  		} else {
> @@ -1336,7 +1356,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  			goto done;
>  		}
>  
> -		priv->target = pdev;
> +		spin_lock_irqsave(&priv->lock, flags);
>  		for (i = 0; i < MAX_USER_CARDS; i++) {
>  			if (priv->cards[i].pdev == pdev)
>  				break;
> @@ -1348,6 +1368,7 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  			}
>  		}
>  		if (i == MAX_USER_CARDS) {
> +			spin_unlock_irqrestore(&priv->lock, flags);
>  			vgaarb_dbg(&pdev->dev, "maximum user cards (%d) number reached, ignoring this one!\n",
>  				MAX_USER_CARDS);
>  			pci_dev_put(pdev);
> @@ -1355,6 +1376,8 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  			ret_val =  -ENOMEM;
>  			goto done;
>  		}
> +		priv->target = pdev;
> +		spin_unlock_irqrestore(&priv->lock, flags);
>  
>  		ret_val = count;
>  		pci_dev_put(pdev);
> @@ -1370,8 +1393,11 @@ static ssize_t vga_arb_write(struct file *file, const char __user *buf,
>  			ret_val = -EPROTO;
>  			goto done;
>  		}
> +		spin_lock_irqsave(&priv->lock, flags);
>  		pdev = priv->target;
> -		if (priv->target == NULL) {
> +		spin_unlock_irqrestore(&priv->lock, flags);
> +
> +		if (!pdev) {
>  			ret_val = -ENODEV;
>  			goto done;
>  		}
> @@ -1432,6 +1458,8 @@ static int vga_arb_release(struct inode *inode, struct file *file)
>  
>  	spin_lock_irqsave(&vga_user_lock, flags);
>  	list_del(&priv->list);
> +	spin_unlock_irqrestore(&vga_user_lock, flags);
> +
>  	for (i = 0; i < MAX_USER_CARDS; i++) {
>  		uc = &priv->cards[i];
>  		if (uc->pdev == NULL)
> @@ -1443,7 +1471,6 @@ static int vga_arb_release(struct inode *inode, struct file *file)
>  		while (uc->mem_cnt--)
>  			vga_put(uc->pdev, VGA_RSRC_LEGACY_MEM);
>  	}
> -	spin_unlock_irqrestore(&vga_user_lock, flags);
>  
>  	kfree(priv);
>  
> 
> base-commit: 85a0cf7926b9e6883cbc515b8b5f77090d3b1889
> -- 
> 2.39.5 (Apple Git-154)
