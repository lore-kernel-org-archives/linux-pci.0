Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651726;
	b=crAqdC0eGC3IA8y8G/Kb6Wny1k6xsaxqXArutfJZMGh59WCxGqCIdbAY4v2zlsxmiQ97
	 +aIqtCXgEJk9SK6kqFvN41bgAVBQldt1c6k6bdbgL72a+VWfD/Bl7bcVonQqRs9SRxnVF
	 8sYopbml33yqSPqV2Oi+hXjaWSfSbioCpbiDzcoR/b5U+NT2vAdVWaLyRyOVz2/aNTefG
	 8IbJNmRSBnrAtwC12CuZ3b5d1T7s0cTjIGvmY0r4QBagOlFiwHjmsNjmNTF1yG27NWAjV
	 9SduWrSyw1VfJq34Jc4bFs95b4diN+AR3Uatn5/wi4b+R8j8hGiTp64wSL2hOQEe3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651726;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HasQrrgJT1tBdEe4I1j9g87xSTpJGs6IVQIT8CuDMsE=;
	b=Vc/2aDsi7NC5ilsQcRg0AAfVuxdBAjFnZCBhlfPHXWC+6NlmpFL/wxH+0BCObh/nxZdr
	 MgJWlcis5o/pB1kGbdj9VlAQolssw7y7PsuiOp/7pV7PFfYjtEF5IP+yCN7fHgaEyBYYi
	 06IanrJxdMlGxuw8WR5NPk9SSNd9BiqnFyPOmOxHv8iOBFvz0HITf31GBh5w1BpQmPFGd
	 vKYj09CfNuKOqjxGUIAYnZE24bnOJpieKBUzDIkYECwHibLe9VCgkDeGCor17GWdCngCQ
	 PkEf/tkscuFDUexz5mZzzUGeMJgudeFAZ8FR1OH0v9pMs7WBD0mRxjOcgF5QTw7deyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D22606A31D;
	Mon,  7 Dec 2026 13:55:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26A791F00936;
	Mon,  7 Dec 2026 13:55:21 +0000 (UTC)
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
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org, 
 conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andrea della Porta <andrea.porta@suse.com>
In-Reply-To: <20261105212412.591931-2-elder@riscstar.com>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
Date: Mon, 07 Dec 2026 19:25:11 +0530
Message-Id: <179665171109.82809.12982423677725704055.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4698;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=ssOw0ZJQvGL7SLHHcmenI8AwEIuUSkT81j61MxeQ6fY=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrFrrCvqs2fkEQvQ3IdkNTIcylr2TTGyj+xXDlr
 C76FR/OWRKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxa6wgAKCRBVnxHm/pHO
 9aaXB/wKZTn8/ZIqh+NGD7kXOHi80M6fK/HMGQROkYd1d6QNyw95aM1SPb+DF35Ytg30GdSUWlk
 Ta4HSROAUry/1Yn52mmah0qCyGpwkQF1fFC5DHLJymtIn4vvqNRSzB3AufcyCp7qv6kmkrdSv8y
 GofmmLNVaYsTgUwebzb5eGBfOX1xISlAGeA5WDhuIykYh/PbTK/fT2AwnX5KbQNIkK2h0ooSHKG
 lvt9/j31utuh6RgaRRH5tzBZliRcpvVvupjMFRNwi/UU2vfZpJmatDIMAgC2TRauL7NJBNEkcU8
 lGVAhwCVlUWNF67EpUw8D3jzZ5ZBG/J4zAcPJDwtdPD0mby1
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-05 15:24 -0600, Alex Elder wrote:
> Move the bulk of what happens inside of_pci_prop_ranges() into
> a helper function that builds up the value to be passed to
> of_changeset_add_prop_u32_array().
> 
> This helper will be used in the next commit to build the ranges
> property for a statically-defined PCI endpoint devicetree node
> when it has a "pci-ep-bus" sub-node.
> 
> Tested-by: Andrea della Porta <andrea.porta@suse.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
>  drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
>  1 file changed, 83 insertions(+), 43 deletions(-)
> 
> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> index 702675672fbc5..b202f45b3660b 100644
> --- a/drivers/pci/of_property.c
> +++ b/drivers/pci/of_property.c
> @@ -8,6 +8,10 @@
>  #include <linux/of_irq.h>
>  #include <linux/bitfield.h>
>  #include <linux/bits.h>
> +#include <linux/ioport.h>
> +#include <linux/slab.h>
> +#include <linux/wordpart.h>
> +
>  #include "pci.h"
>  
>  #define OF_PCI_ADDRESS_CELLS		3
> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>  					       ARRAY_SIZE(bus_range));
>  }
>  
> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
> -			      struct device_node *np)
> +/*
> + * Build a "ranges" property value that defines the mapping between
> + * child and parent PCI address space for each of the given PCI
> + * device's resources.
> + *
> + * Returns a dynamically allocated array of u32 devicetree cells, or
> + * a null pointer if allocation fails.  The cell array is built as a
> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
> + * byte order.  It is suitable for use as the value of a PCI device
> + * node "ranges" property passed to of_changeset_add_prop_u32_array().
> + * The total number of cells in the array is returned in *count.
> + *
> + * Caller is responsible for ensuring the returned pointer gets freed.
> + */
> +static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>  {
> -	struct of_pci_range_entry *rp;
> +	bool bridge_device = pci_is_bridge(pdev);
> +	struct of_pci_range_entry *entries;
> +	struct of_pci_range_entry *ep;
> +	u32 resource_count = 0;
>  	struct resource *res;
> -	int i, j, ret;
>  	u32 flags, num;
> -	u64 val64;
> +	u32 first;
> +	u32 i;
>  
> -	if (pci_is_bridge(pdev)) {
> +	if (bridge_device) {
> +		first = PCI_BRIDGE_RESOURCES;
>  		num = PCI_BRIDGE_RESOURCE_NUM;
> -		res = &pdev->resource[PCI_BRIDGE_RESOURCES];
>  	} else {
> +		first = PCI_STD_RESOURCES;
>  		num = PCI_STD_NUM_BARS;
> -		res = &pdev->resource[PCI_STD_RESOURCES];
>  	}
>  
> -	rp = kzalloc_objs(*rp, num);
> -	if (!rp)
> +	/* First count how many resources will get a range property */
> +	res = pci_resource_n(pdev, first);
> +	for (i = 0; i < num; i++, res++)
> +		if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
> +			resource_count++;
> +
> +	entries = kzalloc_objs(*entries, resource_count);
> +	if (!entries)
> +		return NULL;
> +
> +	ep = entries;
> +	res = pci_resource_n(pdev, first);
> +	for (i = 0; i < num; i++, res++) {
> +		u64 size = resource_size(res);
> +
> +		if (!size || of_pci_get_addr_flags(res, &flags))
> +			continue;
> +
> +		/* Record the size in the range entry */
> +		ep->size[0] = upper_32_bits(size);
> +		ep->size[1] = lower_32_bits(size);
> +
> +		/* Record the parent bus address from the resource */
> +		of_pci_set_address(pdev, ep->parent_addr,
> +				   pci_bus_address(pdev, first + i),
> +				   flags, false);
> +
> +		/*
> +		 * For a bridge device, the child address matches the
> +		 * parent address (including its flags cell).  For an
> +		 * endpoint device, the (flags) cell contains the BAR
> +		 * number, and the two address cells are zero.
> +		 */

The encoding of the 'ranges' property for an Endpoint node is not properly
documented anywhere. Even in the pci-ep-bus.yaml binding, only the constraints
of the property is documented, but not the actual encoding. So the driver is the
only place where this property gets a proper definition, which is wrong. This is
present even before this series, but since this series touches the same code and
tries to extend it, it is the high time the property gets a proper
documentation.

Please update the 'ranges' property definition in pci-ep-bus.yaml to properly
define the encoding. Especially, how cell 0 should be defined and cells 1/2
should be zero.

Nit: While respinning the series, please fix double spaces after full stop in
comments.

- Mani


