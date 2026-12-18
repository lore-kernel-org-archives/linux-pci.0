Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638225;
	b=OpmutiW7xg/yUNyvBJyuuzl2/f3iFzZiIe5/5cYMPJ3j1Oc5eFWZT83dDW84OWMgsTVF
	 W9zIO5wBLgWQzLVK9gk7C7ZXykpl96RR51uq4XCMOn10IxlGKwu+psrG/zrj/TftYqEEo
	 0ScEzMt8KfKf/DSCw+NOSgOykww4IF9iUt0ZPnpFRl+4BSAi0rWA232h5YQKGTn+Y2/JR
	 8u1ApZX/8digPFPw7hYK3QJc1qIEeJ7FsePQVoUS3xw6XOUmGAArc/E1fcvw5Wvbi22P7
	 Q1T5v8evgebCB1ym1302IkTpzzBL3BykQggClKrz7cVvr0wHGiiHavJyZ2RFq3RKktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	b=uFq8DsV5pImf6lLlvddg7r6WuO2Se7uxn7h8wyooWWNGohoQSnhI3ul+zhf+u4ukXCd0
	 HXkBoX3z7S20vI5zbWVBxGNTDV4nj/AZWcmqhDlWs78bMUaGms9P6ow/LsEOcjDGpot9b
	 11lb9zxpSmouEH02RdFNVq5CNu95skknJ4N51DDgXZuXxUG3BMG9619zGEpC9+M5xZhXB
	 9QiFPe6MFD522l1ZqhzOTXkbT2fbG6QPq/U2haqy5IWnzZkFklaCXyxY2QuWJOg0PfXIZ
	 6ayM1Vpoy9b4G4Z/x3eeRJQR3No/b1d3a61mD5IDX/S/vE3RZFiQ0bkDZ/dXq3vnhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81082606A331
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81082606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so18975ad.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=ILsqaTzBgTVZxHXXI0eg5EBQH+gX22vXXyK9mYDQm8KmqSAQt//CeExGrOhuHflGdq
         Z+DkvXZzUQgoIjUgCPUihdSDZB0e2yidfEsPQwqA3dYUfOiCboNxu7zlFiBN6wZTPr7o
         nixNkr2t9jL+qtrVd2XUPMQxrvNwj7dTe2YH2a3H9KVfKZ+LFWzmSc7b02rhcCQTa7pE
         9g2HRHhmPXsjB/1fy0Hqnwtrz75y94r+VKqNvOoumRegkqNGwfg3GuQQljLbFEZLghE2
         9thjEPe6YGwIJuAM+aNC9fhIgMbwOyoNEu9M1Hb2PJhPSv/VypUdtoVU7BhuxL/163rd
         jmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=SIHfz3qgREhQ+niWBN/FxHXhgip2enxod+MR3z2AnQrpGbHUKA/+iDXvCqxIEwyob+
         l/awgoM0kGgAxI9K79skVbVS4Xq9pFU/Tsz/py9DwY6G5dYpEgCwQWquUAWDty9QSPzj
         P/CD3um8sDNwbLOI2llUd+MoUj8zIYJ2n/NpK2M5S2oxH1WYM7Zdbba1orKlc7uv+6QL
         cxfRBRNGEl0eNCgNI1EPT5sls/jJYiK79fDkTLKTr8T3muBf/sjv95s6dYyDH3xqV1PO
         g2YTj+HYa1tDKmJaAFKMB2U9+HJWcxDcsbKSRx9dUI3QZxNAQNZXH6oNGuiHAvUSwnlZ
         dcGA==
X-Forwarded-Encrypted: i=1; AL+hErH6H9oE5W58RgPfjrDvz6gnABrTO+OFCD8EGGLAPAu7zq/w8Ny9bmObJtTnQeZfOIr3alJdF54snbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSyEZgN5UuSmxd3+LvPnyxCgz0w0Xx/0I5RbR/FNa9L2f9Hk5J
	O28u2cTnQBQYrXvffYpOMIIhTK/1bMqpu4zRU32HXEVWpJLVVIC0Bm2eu5AXrE6KXA==
X-Gm-Gg: AZFdTZe51uZYCuSR8jAokAqXgo77xWZufNXHzWy485Wm9DsqPX7Xdp9J/KZu72V2tzA
	pODEV3evx2Q971L/jObHfcn+OsZMWrySwBHLa/abiCt57A7hZWErk7aTASo3I1KbQoBw4sLgb2c
	JP+2eSCVWAo0gNnQlzo0E17B9RAUDFe7nNsT5QXzE3g/TeBAh7VjCXNo5xs2Q+PmRURt4OQ5piF
	Hz1iAvr5TyHTafo0MlbGOlu4EIlK4J9VyLF0kTQ87+Glm0zVTQlxqYvumOUwUDWS0jt6qdJxvke
	vqcadBkMV6Eb4cPZxLtrGyaSf1NDGQuPNRFtn27skt7XqwkXy/7XZGCrHN9Z0T7aDoCBAczY0ZH
	LWR3wq57BG0UFkBzb9ri6CFV9yuBVr1jhxYIkaTTHdiXKuAf/QKZZg6UlTkEU0X8Xz+Nu2hdxb/
	1KzAsYRJcFW7Z+HnPauFD6T96jeA5A/Og6/Foj8nU16ehT64WUb3uDVNXF1HPd3DY4MZxZWHPWo
	eCpHK4ZWKmc0i6crqv3h5qHfQOV18i1m0Y9FO69vrgfXhVcC9WDaX+03ZQm1oKThQWrdz8t0T4+
	HPGXjWyP0cug3cEmGhDCGELaKhI1yRSZfm+TyQnBNsqMGrRwB62WgAFow/zd1kMJDw4px9mzXxx
	2EecQBkuiIZ6noJHyDkLVW8HtMiP4NgXp
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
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
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>
