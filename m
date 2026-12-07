Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666690;
	b=iuNoppQEVFyXHm3Gjz3q00xJcrMIgPtdEW5JM1ajp+1Jh9+3qo4WUEzwOs6JTdoBtU3D
	 xbBBV9KSFvRzwJmM2TNbL69yCGq4+qUmeNgEZM40285yg36yXBP2jsEuIX13G6v6dlQfZ
	 vpq9gzHrWaft6y8CRBjhNGqEfmXPC8OCGL5cPqCf8oUe4gSkzOZ2BDOsrpvZDM9FeiRdn
	 fzYTB9wyPzR1sapc1SFge7Fqtlb9IcBHExhccn5ln0ZnrtRmR3JjVxEtABGsg8vZCfaBW
	 yShSshe2p21nHCee2l8UU3Ba36k2FA3zdts+wruYJ5CZrZ8zfDVqIUBACoannulWO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nzDbamppzY/+CR2y49I3WBKz0e01x3iYyzFxE1n2qCM=;
	b=tHi/aLQGrW5yWn27fpB35PVxTyFjmcIz3Rk+zNlqy2PLjYgdeQYdTQxItDdfh0F9cuf3
	 PSH9GI5+j9u6Ib3I1uBTu/T3PowVDw0L6LOHar2BbdWZyLjjcWTBUmSiA9urhFRaTScL/
	 PsKamwCLQY76CDgo92I5Idvm3bGHL6aseBzI4KFJee6GzshNeTlNXzRNk85REuKWrlnL9
	 SrWaiwFSQWkEfjLc2agqy7xEYLt7/SZtl3TjAXqLrBbiZWhMY0aNJeadn80HfSO4+l8Qw
	 XtPNEr2maCzx6oYwt0tBBrG8hKWzVsn3h2cPROyGg81xpTpxM7oD3dRcsAFuF1+1qPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4anUZES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA50C606A680;
	Mon,  7 Dec 2026 18:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4anUZES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0530F1F00936;
	Mon,  7 Dec 2026 18:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666690;
	bh=nzDbamppzY/+CR2y49I3WBKz0e01x3iYyzFxE1n2qCM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=l4anUZEScyW6EiOwpk0lHu21uVbOddOAIox9fCdwccxaav1nAW+onZFV3cBe96BdR
	 O/hGKHk0PqS6OJ7vr35dIkw+lFFbxzZnxn+HXYl1+vezwQxPd12pYu2o+H/fD9meRr
	 YKlG530VcXgJSHSQZ0MbEc9mfRYPtK4Bc9BLifrHUz8AQAaT83HfoGpRJffSVdkTjm
	 EIL3QBsfzoT8397UwVQGlS1drzwSz7I8QHfXBRo4l2EtupQUhWla4TS3RkW1M/Y/5c
	 WLHda8ckPIQcqpuxetzYYw62xdvTznGPkLCjTyyWTAeNHxKfmrb8aUzr4t9RuMjjcE
	 tOfSz7CtOEKbA==
Date: Mon, 7 Dec 2026 12:04:48 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI/VGA: Serialize per-file resource counters and
 target publication
Message-ID: <20261207180448.GA1342164@bhelgaas>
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
> 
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

Applied to pci/vga for v7.5, thank you!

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
