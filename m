Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919732;
	b=RaoPLS9x3TKm8widqywoRZghD9AE1sGpzshn00exMZwNq+F5DU05FbX3g0Wq4GexI9VS
	 BXmJ33zWFTinBkGUpbUGZRutrXL6KMY5VvdlU7AGnJnH7sfS6xpVVRY+/CcIG3x+R5/n4
	 l9piPwQZDhfmpMI7vKDRjHGw+lJuF85jPNXDzGyN7Y8P4uvqd0vu6DEVhq5iCeLW5Fwv9
	 2++2g/YoJqy/E9aWkMOVbPoath1EippeobzLp0Ik1yO7Jqo+MMM439Y+7rX4wj74mjMPP
	 N+AlDJKDvyV8KDxuEYQ0pvywV/2CF+EOD+0LgcgUDPCkCINwrA8mhB50pqW0I0QptVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=ROe5GUw6gUy6ugEnYQl42bkx+UYDhgz3wfpk+/qKqC0=;
	b=sB+y/WXMTVgJziwbqMPO8PVa6kbLOymCUP0dG5cAH5khS9XdkPbOGDMni1M4puNuaqJL
	 lFFtHV1BmW4TGYdG7O7zdkFFlDZwYKdWyXQtRlX2K1WrU3lUbbmHFi1Lj4cQgNtZif0a2
	 vNmleVL5+txqKl2VCUNC/S08/5vTCXiA5Db1ks+TRGj3tG5uk61349dFMPeG5T1OMcG2w
	 n6XOzaltyJf8cbLUEAjwcXQ6U3djFTX0Gl/80jJRvabn/o7axf/3vcyK6F9B7R4XeKLqa
	 EHFbnpmvs8qIpqX7ydPCuKF8EPbszfekf+4+unC60yfOCuJpYn/rsdHjv0m+9/HwNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1XNYAqZ;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD21B606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 06:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD21B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1XNYAqZ
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f72a58aebaso4450855ad.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 22:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919731; x=1798524531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROe5GUw6gUy6ugEnYQl42bkx+UYDhgz3wfpk+/qKqC0=;
        b=h1XNYAqZhgxDGYznF2Uy5Co2kNxxGfXX8O0RojYuXHySBSOwvCm5irn3dRYCp5OyOo
         3Ay/IO9g7CxwvtTIGzhPaRDsXYxLgyVE0x+XhWTQMSL5rUSZilJ9FtI6pnO4rU0lrVNE
         XYDHGR5Z0RNbgqdR2L8IqvLojseCkz4Cq605vmKYc+ZdByrMC5y6vvhHUsQ0fFYjuBlT
         r8BYcJNalwG/SqdwwhIMy3afiDAfJwiOsNY2/OZq+OTK65KD5OXnAzGbGe7B4VfCU/m2
         aQN6LrrrCZBzTiyQlUK0VkNVRMMG4+F0M3G/U6aDByTECMpQxu0JoVanz+DN8mq9Vx2q
         /qDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919731; x=1798524531;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROe5GUw6gUy6ugEnYQl42bkx+UYDhgz3wfpk+/qKqC0=;
        b=DeJ0xmLxC2B9moD40Hjorn14cCz376XzyHLF3UdOC9PCseHxVT6di606tZb5zuI3KV
         BEGX71I1U3c/0x3FFgosUqAUoDX3vX+SE09JF1ChNcJOU5H+dOCrgG64oSRiuLISsdP8
         /FYPMGId2WmDi45PCUvlfWRepzXys7qV1G7xlUEWYBwVIqON+xtUXaVF3BACmMPxEnLh
         SSmDWXv+aim6nWNkaA9yRq/th0m9o4HUbOTfYVNLbN3TDd4VBV2tyRc8hIb7AjgxWQOS
         IJKGdywQ1gZUchtAenA2rVvqlqNYZp9x/sDyxoVJRXegAQeK6ZRN3uUyZSl7pC+9JF0v
         uajA==
X-Gm-Message-State: AB4q+uF2dnb5LXc7+7gBIB5GrbtoglI18xSdW89LaaZkDwnDWa7i7Y/w
	Nn93zy87wHfzfcXo2H+2eXrD2+ObK6OhoreTb6qvsk1QoHH+L5R7D7F9t8s5hiFw0T6rA1IA
X-Gm-Gg: AZFdTZdP8qUXTAv27xrfB3OjrENGlTmvtCks2osix/xQtVUPW8Cx7H9gMwqGZPHM8Yf
	/YvuGSddaXPfBAX05IlRv38yc9nfn/ZP6scHK4FPTLlrhoz1HSttBZCfrUWZIqz8vZ2sjwiTuhG
	cB205iiX2cnaDGNYLIuHjYFNPbTCnXq4J88nXhycCRVSoYllz993rEwdMrqKQ0gjWfyGiNtStvN
	k0Sdg1Pz+nzXxXzv/GVG5oaH1qNls9QRST0oFZrpKRqtQcthVf4ITroINeXCpZh1/yRmj9ORIDz
	3nkAepgKkZV37D4PiujPMup3firPB6ySbm19MxTezO1H4x9vEy5tLJLbdW4Q1lsNqAx7xrCWvYN
	tzmBqYhtuGkES9T+qyq5dXqOspW5g9gmELq+IiFx2SpGOmYaV5tbhClbR01DRZGhFE5CDaQPU+i
	2Nfr9AxMx9lZrk3Sursyw62Qc7eOt9zvIFiYgJuXMlgJ/jA/Hse0qRdnD6PGA56b4wYulJQa2Lt
	m2yHHab3PGpraicx1QO/YmzCaJ4fm0BtNgQEnfKCaglsMRnKuPoRCfOxdggkk9ip71bZhR3dbza
	yFxU2DbcJDEf0fu0Z/ElqJsuzDJy68B/U/617a47MDu1zw8pRjxwzQ==
X-Received: by 2002:a17:903:284:b0:2f7:5d3d:43a6 with SMTP id d9443c01a7336-2f7723002c6mr9040005ad.11.1797919730753;
        Mon, 21 Dec 2026 22:08:50 -0800 (PST)
Received: from [198.18.0.1] ([2001:df0:a640:2::19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm59404815ad.26.2026.12.21.22.08.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:08:50 -0800 (PST)
Message-ID: <d1676e34-1c4a-4b10-92af-a98f2d9c6279@gmail.com>
Date: Tue, 22 Dec 2026 14:08:47 +0800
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
To: jingoohan1@gmail.com, mani@kernel.org
Cc: linux-pci@vger.kernel.org
From: =?UTF-8?B?6LCi5oGp5rO9?= <enzexie86@gmail.com>
Subject: PCI: dwc: Why is a second IRQ required by pcie-designware-plat?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi all,

I am currently working on PCIe RC bring-up on an ARM64 FPGA
platform using a Synopsys DesignWare PCIe controller with
Linux v6.18.8.

The platform uses the "snps,dw-pcie" compatible string and
the integrated DesignWare MSI controller. I am trying to
use a single interrupt resource for MSI without relying on
legacy INTx interrupts.

With only one interrupt resource specified in the device
tree, the driver fails to probe with the following error:

     dw-pcie: error -ENXIO: IRQ index 1 not found

When two interrupt resources are provided, both pointing
to the same physical interrupt, the RC initializes
successfully and the endpoint can be enumerated.

After looking into dw_plat_add_pcie_port() in
drivers/pci/controller/dwc/pcie-designware-plat.c,
I noticed that the driver unconditionally retrieves
the second IRQ:

     pp->irq = platform_get_irq(pdev, 1);
     if (pp->irq < 0)
         return pp->irq;

However, I could not find any subsequent use of pp->irq
in the RC initialization or interrupt handling path of
this driver.

MSI interrupts are handled separately through pp->msi_irq[]
in pcie-designware-host.c.

I have also checked Linux v7.4 and confirmed that the same
IRQ lookup is still present.

Meanwhile, the DT binding in

     Documentation/devicetree/bindings/pci/snps,dw-pcie.yaml

specifies minItems: 1 for the interrupts property.

I would like to understand the original design intent and
have a few questions:

1. Is there any specific reason why the second IRQ is
    still mandatory, given that it appears to be unused?

2. Is a platform providing only a single MSI interrupt
    resource intended to be supported by this driver?

3. Is pcie-designware-plat.c intended to be used directly
    by platforms that do not require SoC-specific
    initialization, or is a dedicated glue driver generally
    preferred?

There is also a potential backward compatibility concern.

Some existing platforms, such as Amlogic AXG, specify
"snps,dw-pcie" as a fallback compatible while providing
only one interrupt resource. For example:

     compatible = "amlogic,axg-pcie", "snps,dw-pcie";

Removing the mandatory second IRQ lookup could allow the
generic platform driver to proceed with initialization
and potentially bind to these devices before their
SoC-specific drivers.

If such platforms require additional initialization that
the generic driver does not perform, this could introduce
regressions.

Would this be a concern when considering a change to the
current behavior? How should such cases be handled?

I would appreciate any clarification on these questions
and any suggestions on the recommended configuration for
a platform with a single MSI interrupt resource.

Thanks,
Enze Xie

