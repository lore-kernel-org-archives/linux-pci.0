Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849266;
	b=bBvs3r5721piqA4jEZL9bcgriF0ezIAsWzEdOWZ4sDNf+SsRdBBEPQyCGuSRJb0ztiwu
	 vAi611IxWBAYy8JMWmOCcFnM9l6ztMeEivjA8mIVnYUKtfcsjKTBFAJATKmI0kK85SW4t
	 SFNKfrK1tdOMFc3jEgm6M9yqjSiXnezz0+t6xhRTtk3mHV+8RD4MXhQ3ZGqxofZbN4NTr
	 h3z68TVPsW/rIgDtc2p9W4Qe3g6FYvI92b70YHEie4LqDyeqUHWnBSbo8CYhxQm8qbe6I
	 Q98RrabzKd25ZtZtQOQh1qfJDKRk+BjQ60YYjPwwgIGp6OVgtyy4KJMlXiYf6PYVFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zzLYXNduMRLpmEHLdVy+GPyoKDDwCqaYOYm6TnJTNjw=;
	b=WR7HASrEb1/I1YJDeRvptrK3UrkqvklFzSBK+kJm3zQmvYpP4B+EHjhSoCqVi+qqfUGf
	 ElPOWsPa9aeprWhNnPTSnXfKeTuNQsL43VD69s61PzFEfG/QLQuku6jwZ0wJjpAYraDSj
	 +lNDcnUbJz9dyBtCYQttglYkZ08i8EsL1UngDgV4p6kCQ3M5KfVyZnLKEUKq1u3ZV2oiz
	 E9Anv3adzKZRJm2p74eeGVLZrPUQ0ETc719Re3PmebtsGbLxypE4566Dz7sxGW0iYfvqu
	 M4WML+ZKEtdB890gVut2qEJDdI2WBdld0DooyFlR5dNnpYOf51D+wN8iLAVnlMwJ9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jQ6mJ/z5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5656606A332
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQ6mJ/z5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE7F1F000D9;
	Mon, 21 Dec 2026 10:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849265;
	bh=zzLYXNduMRLpmEHLdVy+GPyoKDDwCqaYOYm6TnJTNjw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jQ6mJ/z5EWEl8lA2EuXONfzA5YHtJLmEzyt0MnzBP55cHPR9BhCl/0W1G5rE+Bl8i
	 TnjAZ4+NG1DuGD6LX/+0fgY7E3vMAKQaak/MxI2yama8/R7vIMcuLgiYjsqwV3xIjJ
	 CFNHgLyHdqjkB5oAxhbhtZtvbTN3g6vq6w9UWu5bic5fyzXf488/y1U8raqDacJ8J3
	 CI5EJ/gIPGLT36W81rvqjULANof+n5VWwjEXR6sShgZ5WohD4sz5ZFWvLFHqj5U+QU
	 d1OFh2i7imip1H2bTY+HTWEezjkcUa5nQz4Awn7moBS3wlNkzoE+NJZ9pMsW4NNFVs
	 l1s/s51vQXzgA==
Message-ID: <sashiko-outbox-281487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, linux-pci@vger.kernel.org
In-Reply-To: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:34:25 +0000

> Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
> device_schedule_callback()") replaced device_schedule_callback() with
> device_remove_file_self() in remove_store():
>=20
> 	if (val && device_remove_file_self(dev, attr))
> 		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
>=20
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.
>=20
> When remove_store() on a child PCI device races with concurrent
> removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
> bridge's and child endpoint's sysfs remove attributes, or hot-unplug):
> [ ... ]
> device.
>=20
> Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of devic=
e_schedule_callback()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221102306.8542=
8-1-huanggaobin23@semi.ac.cn?part=3D1
