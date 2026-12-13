Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185316;
	b=Zpq/XIF2Zh7lqJyFDQaM6nX3equdFyAwMbxTgAK94oopIeRybiBObG+eZ+YYzPoXnDck
	 qxC3+LqjowbfXWIswWgvmgaMZPgwYNSGy/yMA2n/OrpEHXnhxo80TR9X9S8Vh89ueSpji
	 Xh/CQkOROtsJ9COFJsX3HKb5PjQU9HSWuspVzx5PCYiKJ0rbrG00xSqUdcSVPoCsH0c2i
	 mGBXPDyFLrH5HNA/0ulb7ry95oEl6Ial9xmbbQeB9KJznWQBl4IqjstcoeYey2A0OTXOR
	 fzyB3/GyU3DRTWLQxxvi5j4rGDDRPT+CD1UoT1WBJrCRMwWYI7fZYT0GP3yeWH0LJig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185316;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IrctuER0vACJIU6YC6BXcBVSTp3xRq29VSK457A2PJY=;
	b=af69Kgt0PD5SOGW0poqmEKj7nDjrRr3Qak8y8hw5u5CQ6PPD2GXysQ048ymSYQbr9NUj
	 5lQga734sYC+oW2mr9ivJPt4+u/qHsCqJet12Ig/8LXDLvleXTpGC50zl9Cop+8lzanGh
	 YVpyEIpXlTBKhbu5Mk2WzEeDEC4jxrO13fXRsXc51toUyg5DWwPO6hoXA4ZXXZtPRymWe
	 UxM6D/EUQE45WaP3iA+r01535rOVGvJYj9WAR2xtAcDCyONCCis4nxiAyJu2DR0OLgMUO
	 aA+g9HoymiqtwVuaYn/0hzdfV0lOz2lnJ4hj54eYC1l9z7NTQY2yo2NpGFa8ISvfsSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfiuank3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808C6606A6A2;
	Sun, 13 Dec 2026 18:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfiuank3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D661F01566;
	Sun, 13 Dec 2026 18:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185316;
	bh=IrctuER0vACJIU6YC6BXcBVSTp3xRq29VSK457A2PJY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Hfiuank3MkKmv68fHM7KPeWjAkRmXgeSK/2ERJTls4iprrWAagyRv9bNXoJUKpfNW
	 SI/wRcnbMqEm9hEB4aN63bHdzW57GH/LonK1hel9LLXBrRV6KdL8333fND5ICPqgx0
	 HIduCtTIOTt3gt4exCMsb9mJ5d4uZI/AJQIWNmo4Rt/VpLxpbXkusekptjPrYeAeW4
	 Z02SEDgK0Wgmv+C5qHtESrnUEyofB7GGC0CFTmrq4X217/wvfEYfrKrw+5zDLpNRt5
	 y86o6wLBkUok2r/guga0K9eiZLZffW8DHbrn4wDhVF29Ocy7Y+z8uRtOI2wYEQB7g9
	 31oto69neMJrQ==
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
Subject: Re: [PATCH 16/18] selftests/liveupdate: pci: Test bus numbers with
 pci=hpbussize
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
In-Reply-To: <20261202003955.3607156-17-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-17-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527494.320979.17783362084712638829.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=659; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=lacmuV8RJT5Yitxy/eZpCViIW0ZXR2KYKAt7c7/nIhk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8EPGjyxjXnOC4Xl0makkm24Au00raMjgQKd
 Oas9w4U1U6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fBAAKCRC7dyhM23N6
 3lDzD/9jUca18jsjFNtL72tRAg46mUhz9cx60HZQhKHzW2LUPFGGj84WBSZxcjZcUNqfrdXnX46
 89+ThEMbwsccptys4bf3NAaseuoVcu1p4kCZfLVzW3xaWuYYUDeQLOcZ9qtRazbdgpuc0ZVnuzf
 kgTgEd55S4G2stUdpch5Fkf8nCRc9vKh8VudDWEDu1T33qD4Fu40wKOfhk4W9toMrDThld05i2L
 S4m7lgDkWyXPyOTrcG6VFoxvD/2an8binTi3tAfby9GdCtO0ZsJhoyP2p0rzzo9rwOSrvveMZR8
 nQLsWLGIunltZe6diHeWe2qtyscE+paFp5Pa2J1AW9GIfLdJPEKZWjkPR+oTBRi4XAiY42BJYJp
 zPj3L+LMyiHNb6p6si+OVTGTKxfvt5NyWbUJd+d5a2m52h7hsQuoeFhE91FRbm9FheJQyn1NdYY
 2Jb/6bWDhw8FzwPPCOeOYBpLUPPbwhoawRkgyjP+f5NgusTH3+mIcQfg6XEgDowwqMjELs/UOA1
 CHDnjv14i+MYy0G+evM66WEv+UhN9JkAxLjAZsVn68d9PxI5a2EPXVkbF5W1Rhgga7iJ1sHFEQv
 EtMONbAd5Jr0Dgbe5HT7HnCfd6F1NXs4Er+4lD4C8ABiFb/YQcmbhXKF/HwmDTiyzOct+GTgg5m
 lei2N1g77oYmkDQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:53 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that boots the next kernel with
> pci=hpbussize=16, which makes it reserve extra bus numbers below
> hotplug bridges, such as QEMU's PCIe ports.
> 
> Reassigning bus numbers with the same settings as the first kernel
> produces the same numbers again, so only the trace check would catch a
> next kernel that fails to keep them. With hpbussize=16 the reassigned
> numbers differ, so the checks in the next kernel catch it too. The test
> uses the switch topology.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

