Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859712;
	b=sSrpOqqQkW3auTmsNdAXL8XbB4vNMHSu2iRtEX2DlM2A46Gk6umP32UWExiEPw4wqwH8
	 25SHA8KYd15QEJZZX6BBhm0y4PjWvO4LSWK1JJMs4TM6dsR18c/hWncBiX9JYqbqAdUK5
	 a3VDYCx7UqqJifEi1FZhAnCXTtthu7ITFxdR3G75AOn2crD7UM+1hAi/LYcpDAod4KJ4G
	 PHemTSHRlGVD5JCiclOdKhJUhSIe0ZXzz9zZC3Zwo9S/vqqr/p7ZRmR6IIUFmpcDKdZXM
	 1l+NFdvC1DtGnfr5Lzmi6KhFWav8S8bboiZP8Y0VxoUU/B86rxjhjiRZT3SfCwtBROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3njpXDHkzxULFnZwndeUHJDZrM1l3HR1Wuc4JSZSV0E=;
	b=WwV1wa2CwHytfWlKZmJD+wMrJRQcbZJWZY59Hp5RZ0dWgrmTHx1IlkJOnuXA9KgbR10V
	 UVtmM7VjjoVQ+H+aa+dDTZJdPXYMi4VrqltqV8BONOZ7WZMbjArFNlQQJUky90ordctST
	 4l46sQwuoEJAy9n/LKtj/KMibHgmy7/fRO3GP7DfqOuqO54WEmcWH3NXbtqBpLca7zaty
	 JZkFWNSCVrMGgmyrFTmOxeszvA41PS4fcVkI4GGi7KzDPd6KCV6uY8h6F3m1dz7QA3z/p
	 LIF2RvZTX+4zzZOVZFgp3Np05mXH1NJ9rsvG7llPHlCv6lj4WvG6o0j/BALOCZmpqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftuCdSvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F468606A31A;
	Wed,  9 Dec 2026 23:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftuCdSvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13FAD1F0092B;
	Wed,  9 Dec 2026 23:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859711;
	bh=3njpXDHkzxULFnZwndeUHJDZrM1l3HR1Wuc4JSZSV0E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ftuCdSvp4Dj/wizq1PDmuKfr1/kxB3P7o34lOx+BxEe4CnwK2SA8Quopa5bQ1LmC9
	 LDiQj+skoDCU0n69TILjEeEQKJbDrWgCq45fl1PYeVSKErbwWpchk8h5iar0k2pbJU
	 kHkJlyTTVcFY97rGL3bmCuTB1UivOZeSmFXDEr3Vw9yvASIBUqWwdFRTv01hV1X07z
	 YsV5LTSz/Hq71EXH8krXZ9E78cWILP2CvbS+4Mz0QaDRQQZL81KxHwE9oN4MjM+Y7S
	 Ghiux8rFDwbtljrOXJX3iZ9c5ZfoTOaW+APfvE10BoeXcaNt2I84aNQrVZiLlHpS0q
	 wKnSw199X0mUA==
Date: Wed, 9 Dec 2026 23:41:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/22] EDAC: ghes: avoid traversing the GHES device
 list
Message-ID: <20261209234139.32273b8a@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-2-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-2-157aac88560b@arm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 03 Dec 2026 13:40:07 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_edac_init() and ghes_edac_exit() walk the global GHES device list
> without the mutex used by GHES probe and removal. Concurrent device
> removal can therefore invalidate an entry while EDAC is traversing it.
> 
> GHES EDAC exposes one logical memory controller and receives reports
> through the global GHES notifier chain, so it only needs one GHES device
> as the parent of the controller. Find a device bound to the built-in
> GHES driver through the driver core and retain the device reference until
> module exit. This removes the EDAC dependency on the lifetime of struct
> ghes and the associated list entry.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
> Fixes: 802e7f1dfed7 ("EDAC/ghes: Make ghes_edac a proper module")
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>

This is using some very rarely required paths.  I'm not really a fan
of creative solutions. There is a lot of history behind these drivers,
but my immediate gut reaction is this very odd use of the device model.
Can we not spin an device up and follow normal driver bindings rather
than poking around within the driver core?

> ---
>  drivers/edac/ghes_edac.c | 38 +++++++++++++++++++++-----------------
>  1 file changed, 21 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
> index d80c88818691..df36b3b9d8dd 100644
> --- a/drivers/edac/ghes_edac.c
> +++ b/drivers/edac/ghes_edac.c
> @@ -15,6 +15,8 @@
>  #include "edac_module.h"
>  #include <ras/ras_event.h>
>  #include <linux/notifier.h>
> +#include <linux/device/driver.h>
> +#include <linux/platform_device.h>
>  #include <linux/string.h>
>  
>  #define OTHER_DETAIL_LEN	400
> @@ -57,7 +59,7 @@ static DEFINE_SPINLOCK(ghes_lock);
>  
>  static bool system_scanned;
>  
> -static struct list_head *ghes_devs;
> +static struct device *ghes_dev;
>  
>  /* Memory Device - Type 17 of SMBIOS spec */
>  struct memdev_dmi_entry {
> @@ -505,7 +507,7 @@ static int ghes_edac_register(struct device *dev)
>  	return rc;
>  }
>  
> -static void ghes_edac_unregister(struct ghes *ghes)
> +static void ghes_edac_unregister(void)
>  {
>  	struct mem_ctl_info *mci;
>  	unsigned long flags;
> @@ -541,32 +543,34 @@ static void ghes_edac_unregister(struct ghes *ghes)
>  
>  static int __init ghes_edac_init(void)
>  {
> -	struct ghes *g, *g_tmp;
> +	struct device_driver *drv;
> +	int ret;
>  
> -	ghes_devs = ghes_get_devices();
> -	if (!ghes_devs)
> +	if (!ghes_get_devices())
>  		return -ENODEV;

Why do we still need this check?  I'd have though the
driver_find_next_device() below would fail anyway in that case.

That would mean throwing of a suitable virtual device (maybe auxbus) in
ghes_probe(), having init just register a driver, and finally
add a probe / remove to do what you currently kind of have in init.


>  
> -	if (list_empty(ghes_devs)) {
> -		pr_info("GHES probing device list is empty\n");
> +	/* GHES is built in, so the driver cannot be unloaded. */
> +	drv = driver_find("GHES", &platform_bus_type);
> +	if (!drv)
>  		return -ENODEV;
> -	}
>  
> -	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
> -		ghes_edac_register(g->dev);
> -	}
> +	/* All GHES sources share one logical EDAC controller. */
> +	ghes_dev = driver_find_next_device(drv, NULL);
> +	if (!ghes_dev)
> +		return -ENODEV;
>  
> -	return 0;
> +	ret = ghes_edac_register(ghes_dev);
> +	if (ret)
> +		put_device(ghes_dev);
> +
> +	return ret;
>  }
>  module_init(ghes_edac_init);
>  
>  static void __exit ghes_edac_exit(void)
>  {
> -	struct ghes *g, *g_tmp;
> -
> -	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
> -		ghes_edac_unregister(g);
> -	}
> +	ghes_edac_unregister();
> +	put_device(ghes_dev);
>  }
>  module_exit(ghes_edac_exit);
>  
> 

