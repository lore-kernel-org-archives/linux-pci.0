Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496809;
	b=J0W/t99VSDtLCKHQzBjXaHxILtBMv3i7iiDr+aDbYK/XTmasbgoe9yz4tT/KG2CJGspR
	 O3KKOQAGgUOSGmkVVF/7NJTYR3l1NqeCazHpXfbnCnea/sTQZvNh0MHJWYp3RoBUoVRQ6
	 Ejc8t4AuJ77AJqHZ3W6CcvgJZH3kJQD3EFqKZuMDd+i3f6fnlhbvf8lnC4cPIlrjz8Iic
	 t/f1Uge3UFMetnvM65NvNNIovoYSvd3KkSFIZcw9JYfwYgynuJr0X/OzSOAQoWPZS02rm
	 tU5wcC5/ku6TcVjRJjdTQlEH6h1SxIQoGm0/uCwf6XR0Nv5E3BG1YJ4EOmLSS8gU7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496809;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VO1C6y/aQBhSmVZEMAPTckgffX7ym9RrHLbMRe/rb3U=;
	b=ZdUViuMZ183Qx1tbCBeOU5Xw1oHRIwB70azz2PtuuAfuOmGj872YZvEzB3R9nFvKrQb6
	 pF+J58ku/J75MVe8w1O4pZGobUQd9zohCKXi0q2PlyZ/nM5pDzOop2ov13a1+hgINOohS
	 ZsVCJS3Kf+ctbFuw+5I/kK1juVcnVHrnwqN2+LSlWmLqnCrYVW9JUkWFUbr0jQrpJre4Y
	 kh5QJO5IhThHspMBnXK2YyCzpp1hR6pqUo6pVpGLQHXxdajrW1qmYjwraM6klIWlcjdPc
	 jwPhdeveukY1S5q/jEjHZX1AF5Hi9+p5NVDcYzyc+ITVMv3yCmzHVJ5EtA93oM2uGGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B6A606A691
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83E71F00936;
	Thu, 17 Dec 2026 08:40:04 +0000 (UTC)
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
Subject: Re: [PATCH v3 0/3] PCI: mvebu: Reset Root Ports with PERST#
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
Date: Thu, 17 Dec 2026 14:10:00 +0530
Message-Id: <179749680069.62896.13204547307042785539.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1524;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=9cBWlkpU489wKFiQNQkQfAXekMuwOarVTtKzCrr0Ojc=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI5/jd3K8NWshWnb5rZp9UP9qwPZwv+iZeRPnq
 C4kSZmP2QCJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayOf4wAKCRBVnxHm/pHO
 9cGLB/4zfy+eA29o7JMGFDzVbN4/lN3YCsBuvBna9DmVWWUmi5y7Y+/gJ5W9PaV9h57JeOVICO9
 m9a7W9+4hC3FcolVvyx7xf5p9MGdH8D4wYe9+AqSLx5XDO8hgRn5A7fJiyPhpWbLLwBAJuc04+8
 uwqHxpLpI8E0HUbWUBsiJ3KWkNC5PFdknASRD4y43IMRNftv3xRg29skKukP8t9lYwUvc1p1Cqq
 +KUYjOBiKj3odiIHOJireTS3Af17ez61Pai2QaKsd7JVvmqEmmnuaPvus6sgUNA8trBxuWaVzpt
 EL62iyJmKddg2LTEcVX4CIrCZbsGlrsLCe2aPE7Hfs7Bn2cT
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-10 15:41 -0800, Rosen Penev wrote:
> Some devices don't reset fully on the in-band hot reset that a bus reset
> of a Root Port triggers: the Marvell 88W8864 and 88W8964 Wi-Fi chips
> only return to their boot ROM on PERST# or power-on, so once their
> firmware has run the driver can't be bound to them again until the board
> is rebooted. Patch 3 implements reset_root_port() in pci-mvebu to pulse
> PERST# on ports that have a reset GPIO, and keeps the hot reset on the
> others.
> 

reset_root_port() is not the correct callback for performing the slot/device
reset. This callback is meant to be used to reset the Root Port in a platform
specific way. Even in your callback implementation, you just assert+deassert
PERST# and waiting for Link up, and not doing anything Root Port specific.

But I do agree that there is no proper place to perform platform specific
slot/device reset (using PERST# signal). PERST# and power to the slot were
historically controlled by the host controller drivers and we recently
introduced the pwrctrl framework to control the power. Maybe we should also
integrate PERST# control with it, but that would depend on the GPIO subsystem
allowing more than one consumer to fetch the GPIO line. But this support is not
there yet.

So until then, you can workaround this by asserting/deasserting PERST# inside
the mvebu_pci_bridge_emul_base_conf_write() callback which handles writing to
PCI_BRIDGE_CTL_BUS_RESET register (case PCI_INTERRUPT_LINE).

- Mani


