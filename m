Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515665;
	b=RxZSnyL1IDGeTRJUpeqVSIilkphYVBi7IGlR/ZWkE9YO1eM6gvz5w4kATH4mikTswQbv
	 IkKlk96s4BPVwvceSyhC3tPKWOpBMw09MGMeBs+5F9J8x4M9JilkpuG2UJnq+sQOIyp/3
	 IMCSxIugswg4fJGvgaYtqTQHHaQYfS1te3/qysDSpaLfhUySpPP0n74H0BuBVgrc9o2P1
	 j7t9jbz2Qpq1CPIKkK9oMJt/yLszb/xM/C46l4S6pQINPvKtzuXWeb1x/DPlp2Dz1rm9O
	 c83oZ7Q8lArpupND3e95PEAY1WOrYYj2+H/NvvU87wBoLIzhTKVPd2/i76//HURQgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kSEGGqgnOQqVPs7af1rljdKWIj5LEuNmJc1TuL2DGvQ=;
	b=mNyeD2wK7DVUTffMpWnS6iRwsPukLkISsLffszUdan5V7fXqhJOBsbjWsQ3a96tfdnDZ
	 ZiMyrSUSHkL2PU/9tQTXtP25wtXn97/69vwZs2YkXoJZsvpVrBg54Q77Werpa1p6aIK6u
	 qzu7NSWjxbBSHmOhtxTVT1d0t1DENUGd20Gexw9ByP62Kvat3SFRm5R/OZzd6T/xciIdh
	 jclyAy3rI7Zm3PAusdnD4mjj3rFg7T6r1fVEqlvA1bLvnsCylyLtYggk8VGfuC360y2l9
	 dsNu+yypH80W2nB+553Ba76rp1k9xzhPu1qv5WJ/OkkY5QGZBzQP0zhfgdvmLbHvkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGn3UCmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789FA606A680;
	Sun,  6 Dec 2026 00:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGn3UCmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E421C1F00A13;
	Sun,  6 Dec 2026 00:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796515665;
	bh=kSEGGqgnOQqVPs7af1rljdKWIj5LEuNmJc1TuL2DGvQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=HGn3UCmy0U8Wgg2RW/QPHfWuCpuA/aX9tk/mDGAenEuL7vm6gIu7T9BqNn+yDaZuc
	 RQ4ctncyE4jaYrju5y3LPfOOMW7g05skWIDM7oQfnUr7py4tlu1JdtDAPvZ65YLYej
	 yEshsZ1lTv63vYFuJ4kzHvXipHv/6QJb9uIS4E7H+bD12rKN7yaJhs5SAcJMonDSxD
	 sYfZk+WwJxL53S/jAxYhP71szUSnyArqJz5xEVSGg+VCFjpW3mHUO0EqfjXrAxxark
	 LRhz8JN5CeyRsiIXdwgZl1BQkcL9cRd1sFcV5uK316Tq40pF5IeoImustojnaGmwcI
	 3PKj3MFNJwhxw==
Date: Sat, 5 Dec 2026 18:07:43 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: bhelgaas@google.com, krzk+dt@kernel.org, conor+dt@kernel.org,
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Andrea della Porta <andrea.porta@suse.com>,
	Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
Message-ID: <20261206000743.GA1177022@bhelgaas>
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
In-Reply-To: <20261205233426.GA1163688@bhelgaas>

[fix Rob H's email addr]

On Sat, Dec 05, 2026 at 05:34:27PM -0600, Bjorn Helgaas wrote:
> On Thu, Nov 05, 2026 at 03:24:12PM -0600, Alex Elder wrote:
> > Commit 407d1a51921e9 ("PCI: Create device tree node for bridge")
> > introduced the PCI_DYNAMIC_OF_NODES Kconfig option, which creates
> > a devicetree node for a PCI bridge as part of pci_bus_add_device().
> > Its successor commit ae9813db1dc5a ("PCI: Add quirks to generate
> > device tree node for Xilinx Alveo U50") shows how to use a PCI final
> > fixup quirk to also create a devicetree node for a non-bridge PCI
> > device.  In both cases, of_pci_make_dev_node() uses an OF changeset
> > to dynamically create a node populated with appropriate properties
> > and apply it to the live devicetree.
> > 
> > The dynamic devicetree node for a PCI device will include a "ranges"
> > property, and a new type of 3-cell address is introduced for use
> > within an endpoint.  The endpoint's ranges property will contain a
> > range entry for each of the endpoint's BARs.  The "child address"
> > portion of each range will use the BAR number in the "flags" (first)
> > cell in the address.  This allows addresses within the endpoint to
> > be expressed relative to whatever address gets assigned to each BAR.
> > 
> > Unfortunately, if a PCI endpoint device had a devicetree node set
> > up statically, its "ranges" property (if present) will be static,
> > and it cannot contain the addresses assigned to the endpoint's BARs
> > during enumeration.
> 
> It looks like this can update the DT "ranges" at the time of
> pci_bus_add_device(), but what about BARs assigned by
> pci_assign_unassigned_resources() and other later changes like ReBAR?
> 
> Can we also update the subject lines of both these patches to say
> something about the purpose and/or what the benefit is?
> 
> > This means that the "BAR number" based addressing scheme doesn't
> > work for PCI endpoints whose devicetree nodes are created statically.
> > 
> > To remedy this, modify of_pci_make_dev_node() to dynamically create
> > a "ranges" property even if the device already has a devicetree
> > node--just as is done when the endpoint has none.  A few conditions:
> >   - A PCI bridge node's ranges property is never updated
> >   - If a PCI endpoint node defines a ranges property with a
> >     non-empty value (i.e., it's not just "ranges;"), that
> >     ranges property is preserved
> > 
> > Otherwise a new ranges property is created using assigned addresses,
> > and it replaces (or adds) that property to the PCI endpoint node.
> > 
> > As a result, "BAR number" addresses work correctly even when the
> > endpoint's devicetree node is created statically.  This has been
> > verified by Andrea della Porta (with both static and dynamic ranges
> > properties) on the Raspberry Pi 5 RP1.
> > 
> > Tested-by: Andrea della Porta <andrea.porta@suse.com>
> > Signed-off-by: Alex Elder <elder@riscstar.com>
> > ---
> >  drivers/pci/of.c          | 97 +++++++++++++++++++++++++++++++++++----
> >  drivers/pci/of_property.c |  2 +-
> >  drivers/pci/pci.h         |  1 +
> >  3 files changed, 91 insertions(+), 9 deletions(-)
> > 
> > diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> > index 5a040ed836744..fa9e9377c3eb9 100644
> > --- a/drivers/pci/of.c
> > +++ b/drivers/pci/of.c
> > @@ -17,6 +17,9 @@
> >  #include <linux/of_pci.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_wakeirq.h>
> > +
> > +#include <asm/byteorder.h>
> > +
> >  #include "pci.h"
> >  
> >  #ifdef CONFIG_PCI
> > @@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
> >  	of_node_put(np);
> >  }
> >  
> > +/* Returns true if the ranges property was added or updated successfully */
> > +static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
> > +{
> > +	struct device_node *np = pci_device_to_OF_node(pdev);
> > +	struct property *prop;
> > +	u32 *value;
> > +	u32 size;
> > +
> > +	prop = kzalloc_obj(*prop);
> > +	if (!prop)
> > +		return false;
> > +
> > +	value = of_pci_build_prop_ranges(pdev, &size);
> > +	if (!value) {
> > +		kfree(prop);
> > +		return false;
> > +	}
> > +
> > +	prop->name = "ranges";
> > +	prop->length = size * sizeof(u32);
> > +	prop->value = value;
> > +
> > +	/* The property value needs to be in big-endian byte order */
> > +	while (size--)
> > +		cpu_to_be32s(value++);
> > +
> > +	/* of_update_property() consumes the allocated property */
> > +	of_update_property(np, prop);
> > +
> > +	return true;
> > +}
> > +
> > +/*
> > + * Create a devicetree node for a PCI device.  If the device is a bridge
> > + * and it already has a devicetree node, there's nothing further to do.
> > + * If it is a bridge without an existing devicetree node, one is created
> > + * dynamically.
> > + *
> > + * This function can also be called (via PCI quirk) for a PCI endpoint
> > + * (function) that implements a PCI endpoint bus.  As with a PCI bridge,
> > + * if the endpoint has no existing devicetree node, one is created
> > + * dynamically.  The node will include a ranges property that maps
> > + * BAR-relative addresses in the child to the PCI address ranges
> > + * assigned to the PCI endpoint BARs.
> > + *
> > + * If an endpoint already has a devicetree node, and it includes a
> > + * "pci-ep-bus" sub-node, its ranges property must still be dynamically
> > + * populated so that it can take into account the BAR ranges assigned
> > + * during PCI enumeration.
> > + */
> >  void of_pci_make_dev_node(struct pci_dev *pdev)
> >  {
> > -	struct device_node *ppnode, *np = NULL;
> > +	struct device_node *np = pci_device_to_OF_node(pdev);
> > +	struct device *dev = &pdev->dev;
> > +	struct device_node *ppnode;
> > +	struct of_changeset *cset;
> >  	const char *pci_type;
> > -	struct of_changeset *cset;
> >  	const char *name;
> >  	int ret;
> >  
> > -	/*
> > -	 * If there is already a device tree node linked to this device,
> > -	 * return immediately.
> > -	 */
> > -	if (pci_device_to_OF_node(pdev))
> > +	/* See if the PCI device already has a devicetree node */
> > +	if (np) {
> > +		struct device_node *child;
> > +		unsigned int rlen = 0;
> > +
> > +		/* Nothing further needed for a bridge */
> > +		if (pci_is_bridge(pdev))
> > +			return;
> > +
> > +		/*
> > +		 * A ranges property is only needed if the endpoint's
> > +		 * devicetree node includes a "pci-ep-bus" sub-node.
> > +		 */
> > +		child = of_get_child_by_name(np, "pci-ep-bus");
> > +		if (!child)
> > +			return;
> > +		of_node_put(child);
> > +
> > +		/* If the ranges property is non-empty, just keep it.*/
> > +		if (of_get_property(np, "ranges", &rlen) && rlen)
> > +			return;
> > +
> > +		/*
> > +		 * Otherwise create a ranges property, defining an entry for
> > +		 * each BAR, and map BAR offsets to the PCI bus address based
> > +		 * on the BAR's assigned range.
> > +		 */
> > +		if (!of_pci_update_endpoint_node_ranges(pdev))
> > +			dev_err(dev, "failed to update ranges property\n");
> > +
> >  		return;
> > +	}
> >  
> >  	/* Check if there is device tree node for parent device */
> >  	if (!pdev->bus->self)
> > @@ -794,7 +875,7 @@ void of_pci_make_dev_node(struct pci_dev *pdev)
> >  
> >  	np->data = cset;
> >  
> > -	ret = device_add_of_node(&pdev->dev, np);
> > +	ret = device_add_of_node(dev, np);
> >  	if (ret)
> >  		goto out_revert_cset;
> >  
> > diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> > index b202f45b3660b..44e169f4fbf4d 100644
> > --- a/drivers/pci/of_property.c
> > +++ b/drivers/pci/of_property.c
> > @@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
> >   *
> >   * Caller is responsible for ensuring the returned pointer gets freed.
> >   */
> > -static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
> > +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
> >  {
> >  	bool bridge_device = pci_is_bridge(pdev);
> >  	struct of_pci_range_entry *entries;
> > diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> > index e93f602b9ca48..af21a46cfdb3c 100644
> > --- a/drivers/pci/pci.h
> > +++ b/drivers/pci/pci.h
> > @@ -1324,6 +1324,7 @@ struct of_changeset;
> >  #ifdef CONFIG_PCI_DYNAMIC_OF_NODES
> >  void of_pci_make_dev_node(struct pci_dev *pdev);
> >  void of_pci_remove_node(struct pci_dev *pdev);
> > +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count);
> >  int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
> >  			  struct device_node *np);
> >  void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge);
> > -- 
> > 2.53.0
> > 
