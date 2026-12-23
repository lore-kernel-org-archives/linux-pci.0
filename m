Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006518;
	b=IWhsdpPwvIn8wRK1biVdUrU3oSUV4X81cBvBkqEYKqkk9INWW9ZGaUkXIfah4dKV5Rly
	 nfkSgkeUuXE8LVcjybls9Br7b/KJpVOFdQf0/78nKna7Dcl/Nd4eVabc5GyMVa536vQZ2
	 P4WQDs4Fg2NCKJzwmdJBo7ZAWDwFodrXhTIiHnWhla2a7Cy+vbEaXqknkZu9yI8qxzNGG
	 9q5sCkYxlJsKhKkB41rwtoP1w/L4UFV5/xmxBYx3qB3EsBCFuPFSS04PrfjDQLSSgOyLO
	 AbOpA/yocNvhxEVDns2lA4Ek8d5gJSlCg8Vmq28WnJzKDLUzrC057Ism+g8wmNoufTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=HRYUFOD1f3afejPq4PxEcsWwO+Cfrj+iuZGCSR7VsCg=;
	b=J+MIZprAdxgfFJJz4GsDuVOCHtT7SNpRJvy3xLrwb6+3mVa3d0fUqNCuoEqegz+Z0aLC
	 wIbzHDHicTSXS3FXEIL4VSzkpKTz5PeD4iyRX5RWUQh4eP56nL7uEigxAMRNE/W1bv9CJ
	 HY/KnATs/Xz7OEC17cJj9knfUOUh8uw6rxRxvVhOBl+eKmqEL4cf8Vxac2YlTbVB6q26h
	 bar18aSVhgXkxOjv7KeqjWtD+lR2x8h6R16wqDI7pNf5aedILyw9C/QumiYWL0GaankPa
	 jlL7+U2uDYISWdnZFtZLKsKJDEs8cWEJ0EeVNGUj/i7fNQpFMYk69L8cO03agtMMt5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpFFugsu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B26F606A33F;
	Wed, 23 Dec 2026 06:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpFFugsu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7941F000D9;
	Wed, 23 Dec 2026 06:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006517;
	bh=HRYUFOD1f3afejPq4PxEcsWwO+Cfrj+iuZGCSR7VsCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UpFFugsuxHUr028T7i38JJOqkfOmsfb184lWIA3AJmdkL9ajPSOZfn5hifO3Fdw3g
	 JCnM2/gKzckjYj7Oz2H7sUDGpShq4PdHpmiX/SX6hqlApotm+cwpIrKEJKfm3UQCNl
	 fJlx5hgynvKXs9RE/sCilHwPaabKM1iZaem1Q3LEHmPEzO5AADnBWjIXlg+drLFlJA
	 UeHQBguyA6M8MoENdeg6ef4IeyB3rnFwBYuMuVnXYFE4B0Fhm9Sd6O+7WlUtHQJ+P9
	 XnvRGHenBejXx08zvveZ6n9xwmpFPHAofC2H+Tjem9tFQiFgZFTIbcNXQctkbUD0f+
	 m6kTUItuaPuAg==
Date: Wed, 23 Dec 2026 11:45:08 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	Jingoo Han <jingoohan1@gmail.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Nirmal Patel <nirmal.patel@linux.intel.com>, 
	Jonathan Derrick <jonathan.derrick@linux.dev>, konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v10 3/4] PCI: dwc: Add dw_pcie_mask_msi() to mask chained
 MSI without freeing domain
Message-ID: <aytmHL-Kg-1wVXGH@debian>
References: <92dafde7-4761-4153-b7c2-734b701c9596@oss.qualcomm.com>
 <20261223034836.GA3606770@bhelgaas>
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
In-Reply-To: <20261223034836.GA3606770@bhelgaas>

On Tue, Dec 22, 2026 at 09:48:36PM -0600, Bjorn Helgaas wrote:
> On Wed, Dec 23, 2026 at 08:44:37AM +0530, Krishna Chaitanya Chundru wrote:
> > 
> > 
> > On 12/22/2026 2:58 AM, Bjorn Helgaas wrote:
> > > [+cc Nirmal, Jonathan]
> > >
> > > On Thu, Nov 26, 2026 at 10:47:01AM +0530, Krishna Chaitanya Chundru wrote:
> > >> dw_pcie_free_msi() detaches the chained MSI handler(s) and then removes
> > >> the MSI IRQ domain via irq_domain_remove(). That is correct for the
> > >> dw_pcie_host_deinit() teardown path, where PCI devices have already been
> > >> removed and no MSI mappings remain.
> > >>
> > >> It is not safe to call from the shutdown()/reboot path. device_shutdown()
> > >> does not remove PCI devices or tear down their per-device child MSI
> > >> domains, so endpoint drivers that do not free their MSI vectors in a
> > >> shutdown callback leave live MSI descriptors parented to the domain.
> > >> Removing the domain there orphans those descriptors and leaves dangling
> > >> references to freed memory: during a subsequent kexec CPU teardown, IRQ
> > >> migration walks irq_data->parent_data and can dereference the freed
> > >> msi_irq_domain.
> > > This sounds like a fairly generic issue, not anything qcom- or even
> > > DWC-specific.  There are several other drivers that implement
> > > .shutdown(); did you audit them for similar issues?
> > >
> > > vmd_shutdown() does call irq_domain_remove().
> >

This looks like a mistake as per commit b61cf04c49c3. I don't see a how VMD can
remove the IRQ domains and not suffer from the MSI descriptor orphaning issue.
Moreover, commit b61cf04c49c3 described only the MSI remapping part, so IRQ
domain removal should be accidental. I've sent a fix to remove it:

https://lore.kernel.org/linux-pci/20261223061100.13255-1-manivannan.sadhasivam@oss.qualcomm.com/

- Mani

-- 
மணிவண்ணன் சதாசிவம்
