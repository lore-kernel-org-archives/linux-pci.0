Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815494;
	b=CXMTBgmvP2UIF/NkPuusQ1s1KEb2CsrHjJv3GWNHn+4aG4dRvJY0sAi/GmVHmZODU7b4
	 ozZETtLe9fAUKaQNX+jTjzZjW7YTwgrPHnvpj0TUoSi8z/y00gTjRj7vENsYGQot2ejTD
	 jZ5LV3a+0kvs7eywEKpbkfQOoR9oCIOu9L9ccmVPkx6M7hP4QHtgmGD6z7LQpoTDGmhMC
	 7L2sHNXHv4vixjE7EPVD8eebYdyMFDgrdT1kjv4GpAjz7DIOfOBhgZh3UcB3Gtr0ybp2S
	 x3PpLuyimCMGwdMgLWyjVdUPwJGZhMTTqzcyaOV+0E4dn6H3RmsfO60kFOFnEv3BdHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815494;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gJd9l4jbhae9tBr7DUlM2wPxG94HWtontSGnsvjBNis=;
	b=z3JTB+7pn5Y8/nGmZEJ/f7qWnbqBhmDfrLtOZh4EwxQKW/9MTHi4OGiGTo3NIVIYOv/h
	 uB0YulanxJrcJjv+rVBEDxN4bUpso0UzC+tQY65KVGjZspeZJkGOLnoeWcENpYF8sVflS
	 z1LzmzHquhbppo20vCvYj9gZRwR19zLLvXz14kKIfmsBPkHB66sqxBknncqNIy/9AFRNu
	 dC48IuY0wSPli8j18H0YjBdciwM0BNECSKID52VDgXb/2q5kJ6Pgg9zGq5/BUTgikF3GU
	 Dn/e8mGaohe6Vk7kF676R27YsmCZVEp2anYBFJ5nz8hegHQJpcWuf4ML4/Ky/SfeJGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8CE606A31D;
	Wed,  9 Dec 2026 11:24:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E479D1F0092B;
	Wed,  9 Dec 2026 11:24:50 +0000 (UTC)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, 
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <fc0d091f-2791-4078-a986-7626b239aa02@rock-chips.com>
References: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
 <avUrzss_VTn5m3I3@SMW015318>
 <fc0d091f-2791-4078-a986-7626b239aa02@rock-chips.com>
Date: Wed, 09 Dec 2026 16:54:46 +0530
Message-Id: <179681548681.82809.7733954791754295436.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1629;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Z/mNhu+L++h4+e+52G3GZD9wsfv+XgaWS8+iBFCVwTk=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGTqBspeQtotumVypcGgzvKJMqhiLd7dNIbEpe
 qZ0ffxPjAaJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxk6gQAKCRBVnxHm/pHO
 9bwIB/4oPafmAXlB4i5PPvjsnENRlBC1+Qro5imjo0BfAYZ+znb2NCXg8eqPx+R1IaHnSf6onlp
 bjifgOYODA6IPbfUEPVbe5esxE/wUehejCwt7ZWaUv4slfS9dGv+bXt8+fv/jay7xi7WzBW6393
 /jr2Gwutp/4kOZIWT1QUE42zBLovAIm6OauTh/H46yL4HBqtPdT1Vl6WIkuXF/5+/1roNArU0gl
 NKbijNGo/qt50BNG2nxUUOzLjo8d0eSssQXEkgzb0vtNhGjDUOwf0OYy38R0n9sGrjeNk+uEYkM
 TqyZfm7r4iHrzX0LaDUqvf+xJB+XJMi12Z28PdZJxR2gqfcb
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-12 15:09 +0800, Shawn Lin wrote:
> Hi Frank,
> 
> 在 2026/11/12 星期四 11:00, Frank Li 写道:
> > On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
> >> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> >> callback but ignores its result, so a platform that fails to send
> >> PME_Turn_Off still has the link brought down as if the handshake had
> >> completed.
> >>
> >> Turn the callback into an int returning function and propagate its
> >> error from dw_pcie_suspend_noirq(), matching how the generic
> >> dw_pcie_pme_turn_off() path is already handled.
> >>
> >> All existing implementations return 0 except:
> >>    - the Layerscape PF LUT variant, which now returns -ETIMEDOUT when
> >>      the PME_Turn_Off handshake does not complete instead of only
> >>      logging it;
> >>    - the Rockchip host, which now returns an error only when
> >>      PME_Turn_Off could not be sent at all.
> > 
> > I remember first version it is return int.
> > 
> > How do you know PME_Turn_off have not sent out at all?  I remember spec
> > require continue after timeout.
> > 
> 
> I don't know whether other dwc instances could check it, but there is a
> dedicated register for Rockchip one to know if the PME_Turn_off is sent
> successfully or not.
> 

Spec doesn't mention anything about how to handle the failure to broadcast
PME_Turn_off message. But since dw_pcie_pme_turn_off() is already aborting
suspend if it fails to broadcast PME_Turn_off, we can do the same for
controllers like Rockchip.

So this patch is logically correct IMO.

- Mani


