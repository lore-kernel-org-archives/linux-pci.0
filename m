Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185305;
	b=erWdq+Ga75je3LYVnDnmjND9cQ29wXgyew4Hk2v321mGp6x8zgBqHhu/sI1IxsNcWY6j
	 gBSjbH+L8s3DRCv311BEK8RlpWYqKG4aI6PTr/CxY7b9QYJLBwYAvzn4KG8/XzyRNpzm6
	 8BdNIFhXAIA7LXSUbx9SGVqg4awBM/2unii0LUlkeBFABn483zxIc74lmjVlhtoZ9kEU0
	 3aLnq4C16GZLTo9uPu0/NycPuNxzXI0bNOXJ30fywtxXz9R+MJADNKEltoQeqYRzf1fbG
	 5KxRJe0OElQ5cSOSMg8HYPpqquUFb6Bb9ACD/+27tOpLDtY95stL9kgNaMf+P+U4ltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185305;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g3FBTgLhkuSMhcIvdkUp9YT/4T49c5uJkSL51fY3VVY=;
	b=5LZgU2g0rY1WBPaP1LVcWvvEY2Q7ZqLyfRtSWyzJhFAMVVFi1bfL7h/r1EVued9ZTnnV
	 IPJPT6GgSZMDh6E0FH4igG4/XXkwcqqAdOiD0ItkpyPDanKG6B9EV1soH9TcaYLKxRvd8
	 +gpOJFhEUSNaxKFTNX3PmAH8O8+iAhwkgmkoEOdYC6VQtU/PdByd8HLUyIqtH7FTm/Hdh
	 twUf5DO/SSF7YMe0NuASqWd4wC70cLpih7B3lJ/2i0cuXn7gZgWUZfXv3kI7NrVdFxMBv
	 zknF7vN6WkK1UYS9zLKRfpzio+ttmZglecEz1bMU9IpZSyZTdP+hNJCHBvKSRM2p90Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GCoY0/p6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4281606A6A0;
	Sun, 13 Dec 2026 18:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCoY0/p6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38D61F01563;
	Sun, 13 Dec 2026 18:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185305;
	bh=g3FBTgLhkuSMhcIvdkUp9YT/4T49c5uJkSL51fY3VVY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GCoY0/p6HhJ4SA47gh0B+a6I5wdH0vVb24HNkVnq9ZrulONXxHI8yyDY7+lZfJezG
	 c9bwYtSJWovO46lLAQD4Y5IExBMSsbeoTJR4wqWMV28r5IDj4curFmrtEw41POroM9
	 QT28WzIcBSNo161yTTdkud5Mxrzyeo0zdGRJTey+po5WBpnXiQuW1e/H/cyK0Qkh3b
	 4E4QxZInZlMxpAlnzK+jvgjrkNZ3ISS1V/ZDaptRMoHP/KfSRBK6a13v+KCqcWSSbw
	 1H4zxrQyyYlRlDbCyILRRDdv/hEdVbjBbUzJu/CzwmCSDSSpCJwmmLbczN8wc19+tm
	 Z/eldwFIXaCsg==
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
Subject: Re: [PATCH 10/18] selftests/liveupdate: Add a test driver for PCI
 Live Update
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-11-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-11-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527478.320979.4027780462094121392.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=787; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=TXAiJb/itA1RjxPddrZBFe2WgVftaC/FeYc8O5TgxG4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8BK9qhvZRBbH2QviJRn531GxtWk9OFMwcvy
 vrgS5OI8CeJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAQAKCRC7dyhM23N6
 3iliD/4r9V22L5f4Oa+Mt/jmEsaW0uuKurKeEjN1Jfw7C1mJ6shr+pUg9BOAJWKlTlv3QvSih/h
 lbX1lLNoPH+oCzfTEwx9Z5tgM3tnVqfOiMm8yrf0U3fibeJphVqTz1pqewkGfGGbnWGeQQD4DrC
 vqi9SU7eQ5i5mVxnBAMbwaE+G2sZPFzC8gr5HHPG7FQIWSPTsO4IuAWgfeQxBW/s7K95hTz8omN
 gFPisVto/qTw5S3xgawaz6xvO76+38oDROXn+9NQmRTR/IDt2fV6PQuTge7/llgetrdKTz4/hxN
 oBuGK/TXto7DctwMB8oU5WZFCgyYXlWahwy+ErODY2VWrcR18wsX/goqQpfjkoWS2YnleMZLggp
 u1vmRRGR0K7BkVcWlcHMcrhoku+1oYcvn5VC3t5eLCsFsaWfsh++ZnAghVHm6m6i3qV3S+JIIHq
 alFULweY7RadUGaaIBEsLVNjk6TPcF0Nff31WUdo7Bjgf7c8JTGbLCcq5IroG+RxQe2xNEf7shA
 jiAuMd86vD9NlGUbSpszhubGXNrjh1NdfX3TVxhXG06e7i2cgaJibHk+b82HMZ2VYZWZ4DeR9zC
 QbODeioo0cWxKqZmwn2F/gebCepvON7gDET1RZuK8rWCS9n0nag3gAO9xsJuccw4aWWYs84pziN
 7jcZs8X5AbEaqdg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:47 +0000, David Matlack <dmatlack@google.com> wrote:
> Add luo_pci_test_driver.ko, a test-only PCI driver that the PCI Live
> Update selftests use to preserve PCI devices. The driver binds to Intel
> 82576 (IGB) devices, such as QEMU's igb device, and hands out a file for
> each of its devices through /dev/luo_pci_test_driver. Userspace can
> preserve these files in a Live Update session, and the driver's Live
> Update file handler then preserves, unpreserves, retrieves and finishes
> the device with the PCI Live Update APIs. Other than enabling the device
> and bus mastering, the driver leaves the device alone, so that tests can
> check how the PCI core treats it.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

