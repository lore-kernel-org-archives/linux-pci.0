Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328360;
	b=jR2J+cahPAB4ZOyaD5nPsptFwagE6Qt2D0fIXFrx0AAC3T5/0cSKizT/iMNswiFPesJL
	 NXASmeieMsl6A/8pW710ni9X2DHqW1Zy6EeB/tPiygZDk5Ap/0+2+vqeJq0segjnjq+2e
	 EDjCaE8quXUTONPwbk2V20twS7O/yeCyJaZ1PjeT3H7GEGNEzD6u2yRgB+Ub5fjVv8pwV
	 XreapC7nPrsqNtNgTtZCSU+y3Q8MruPyyP60dlHUfhveOfGTTpu6Y/n0+JUlp2TbicS8o
	 xVuB845ou1PEXCpyE8E5M3yc1mOZ2Xf9zS2SpUH9NIIyQR3OR122uqSBda6vhRW1nGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328360;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BjfPI5VSuqlu0Fci07LviyWGGUbyONV3Rv2/NGOnuVc=;
	b=zg+fHf7pcA6FZnZbcuYcobj3/C4j8UiZ1HIyXYajulPy8RXh5NNu2N+hd7P+Nb2ABxhM
	 8/cDtHVaomkVM5rhYnz/Cql8sdnQMIDJV+dmiLkcv2bMWdQ1yJNc+DDq1WImlabg3iL3J
	 zg0+F0vRn1yrS66YLuaCQMljCWs2TcZ2tAb1AsPhGWYZFkpwCecZpg70NrliXaPCcIUQ8
	 gCVfucsN6gVW2j8wKKGRoErVu3mOrWOYI1XdFGOuShvS5l8opSBuLOFj2gNJmmmo8CBW6
	 1mR33HlXPlS8T5zT96asEN+8VVEqGTD2AhjESBj17LM3UatuqKPFszewTPAxHzyUrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeQ9Daro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3148B606A333;
	Thu,  3 Dec 2026 20:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeQ9Daro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5583E1F000C2;
	Thu,  3 Dec 2026 20:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328359;
	bh=BjfPI5VSuqlu0Fci07LviyWGGUbyONV3Rv2/NGOnuVc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aeQ9DaroXVI3+bVSZgd8m7CYSlmlX4ctQR4AaWmycV4BDU+I4iatuTjt4b6e8ZiPk
	 41bTuNQML+ireL46v+Da/JkBF+IVDX4NVyrpH+aDEbVM16GpkeQMKSF8dC6MmQzmg+
	 xgPqSZaHn+tq3Lltz9Z0jE5+P/uORlPQ5P4uYfhRv40ncsxPCQQnjKrRgPzBVRLOJE
	 MgbOE5Q33In8BuyOks27kEbRrvDz5clpoho1QYjJQtZWvabe1LjutwMYpmPH3sV6U4
	 IaLySxzJloCvSFV4Ks/lu3npdrTHdz+nxYXHoa2PnZHnU63oPiwZdTSfDDT9I3Lm6v
	 PlMJAnHlCRZrA==
Message-ID: <8574d796-3d96-45fb-a8c5-fbaaec298692@kernel.org>
Date: Thu, 3 Dec 2026 14:05:58 -0600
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
Subject: Re: [PATCH v3 0/2] x86/PCI: Work around AMD erratum #1146
Content-Language: en-US
To: Anthony Pighin <anthony.pighin@nokia.com>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
 Yazen Ghannam <yazen.ghannam@amd.com>,
 David Laight <david.laight.linux@gmail.com>
References: <20261203145647.707695-1-anthony.pighin@nokia.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261203145647.707695-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 08:56, Anthony Pighin wrote:
> AMD erratum #1146 leaves the DPC RP PIO SysError register of affected
> root ports in a state that escalates RP PIO errors to a System Error. On
> our Family 17h Models 00h-0Fh systems that ends in a data fabric sync
> flood. Patch 1 applies AMD's documented workaround to 1022:1453, the
> root port of those processors, where it was tested. Patch 2 extends it
> to 1022:1483, and is kept separate so it can be reverted on its own.
> 
> v3:
> - Drop the CPU family/model check. 1022:1453 only exists on Family 17h
>    Models 00h-0Fh, so the device ID already limits the quirk (Mario).
> - Add patch 2 for 1022:1483 (Mario). Its commit message records which
>    revision guides do and do not list #1146, and the quirk comment notes
>    the other parts that use 1022:1483 (David).
> 
> v2: https://lore.kernel.org/r/20261202170954.148541-1-anthony.pighin@nokia.com
> v1: https://lore.kernel.org/r/20261201041109.2656367-1-anthony.pighin@nokia.com
> 
> Anthony Pighin (2):
>    x86/PCI: Work around AMD erratum #1146 on Family 17h root ports
>    x86/PCI: Extend AMD erratum #1146 workaround to more root ports
> 
>   arch/x86/pci/fixup.c | 30 ++++++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
> 

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
