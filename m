Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031004;
	b=idvMHtrAlfLMEB+oERJEVeV6otC6AEZAyyHK3yrgJMGhhUPU2sMhRM4B6TqOXBlKepwb
	 QXG27ZSF2N4371e270WbFL97Jr++jB4r/EgRhjJRaoDHDVxjJ9pJo7lKh8CVDpuVRpP/O
	 xz72Iua3bWt1LgT2JFMoMzUQaSu6edgjpUJRAH/CMGAdErY3hHbNnIoSGKVZ6Lqjrp9a+
	 hhpD2VFCu3WNaplceFC7w/hnl/yIjNNHEl2CoVaf8gNhXNXrTD/uf8bSdGnVYwqsCV0bM
	 /9ob/+eFYAriqMMDSyxp/So/eVbrAawBdV32vqKFTZsTX88PcC1P/kpIOpJ5j+Xev7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031004;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=A1eYGdebZAGBLdViQuABdjvhDqcEkvg47Cu3ugdzpAY=;
	b=BNdaUx5BKFyadE4CSIgQfUS3EDchk8UmbLdFn/EI8duML0lWh78vRk7Nt4I009V8REZI
	 AKOQUr007S7XKm6bx9QRuhB0hXtKHKCBZt/ddjj2mOyS+hzCngljhTflmdnqbTbk52uf7
	 50yg2ViaimcQG/2VW9IXLeAzM7avxukp+MpTLv0dv+8/IZUqa51O5oeeJILPu08IfhAXw
	 EDV+3ij/LwblJ/ye4agES638oCglBg/VRIUY4Jr10/sHP9pt4FdlqLUsYieX9s3XUDmqF
	 Bt9I5MQbXMZzDYKLECea0Voeu/HgvOXtXqCPYSHDzanGIVkfKzg6T7D+Q8rqHZeA+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJPyrN0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B53606A31A;
	Wed, 23 Dec 2026 13:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJPyrN0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353EC1F000D9;
	Wed, 23 Dec 2026 13:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031003;
	bh=A1eYGdebZAGBLdViQuABdjvhDqcEkvg47Cu3ugdzpAY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MJPyrN0rq5ojy+JaXszzPWSHZrWZw69FL0khU3AzLEEJzxt57++A95IQg4svT58vn
	 +yZhTqfcWXzotm36HLzHhO3Y2e2FkW6257AZEsHBtONf6cIvwd+NDkWselCQ1OM4zV
	 FWgGBkoIAcpvxhikvlMGfOApoaRp7MDhBavb4sU6adLvKBIcOD0krdEZhv1OBKo/YN
	 LbxXPME5JM+wIBkckd8eoEXWrePCBUpl0dBq/OgyabVLKqrmOnRRVLaYnP0AmztrOP
	 N9ox2U71xMVcmtnf+P0YSnNbgjkswXwXfOd/3gbQt+LcD2SXpZ8MDpWL0V0A/V6tUg
	 UOMDds0txDYwA==
Message-ID: <fac7e19c-8e59-43a3-9104-6ba8dffad17a@kernel.org>
Date: Wed, 23 Dec 2026 07:03:21 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] x86/PCI: Disable native PME on AMD USB4 tunneled Root
 Ports
To: Lukas Wunner <lukas@wunner.de>,
 Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-usb@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 "S, Sanath" <Sanath.S@amd.com>,
 "Natikar, Basavaraj" <Basavaraj.Natikar@amd.com>,
 Freeman Z <SHD-ISAC@outlook.com>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
 <20261222-amd-usb4-rp-no-msi-v1-3-2edac94e0a1d@amd.com>
 <ayuoTvkr_eaYyPqg@wunner.de>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <ayuoTvkr_eaYyPqg@wunner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/23/26 4:54 AM, Lukas Wunner wrote:
> On Tue, Dec 22, 2026 at 11:06:47AM -0600, Mario Limonciello wrote:
>> +	nhi = to_pci_dev(nhi_dev);
>> +	if (nhi->vendor != PCI_VENDOR_ID_AMD ||
>> +	    nhi->class != PCI_CLASS_SERIAL_USB_USB4)
>> +		return;
>> +
>> +	pdev->no_native_pme = 1;
>> +	pci_info(pdev, "Disabling native PME for AMD USB4 tunneled root port\n");
>> +}
>> +DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMD, PCI_ANY_ID,
>> +			      PCI_CLASS_BRIDGE_PCI, 8,
>> +			      quirk_amd_usb4_rp_no_native_pme);
> 
> Instead of applying the quirk to any bridge, why not apply it to the NHI?
> Also, can this be #ifdef'ed to CONFIG_ACPI?
> 
> Thanks,
> 
> Lukas

The issue isn't with the NHI; it's specifically with the PCIe root port 
used for tunneling.
