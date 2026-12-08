Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748251;
	b=bVI3tIM8h3AHT3EqTDR5wcbx9aXfpJwgzxxK7emYbefBjrdgFBy7AUiYlR9D7WVqmYgD
	 CmSfHUPzo7iwYsvhv7D247H3YUPQANOOlHOkiAy2m73/IMIfGDQyMDnzsdOXrrYV1/izg
	 0v1PheE3rwG+e2Kbpx27W2kDysCzyZ2E8+8a+H4Ise/8V+qwMlS8BRoyCE7PrMzvb4Sbu
	 QziPQJEGP/kPbp0OPCBpC+RQJfurPrMuZVwPx7DHj/W6F4lpP0U/FUmvFIwkkll9KF8WB
	 7jwFaMOW78/oE4I0EkCkuSd2GMrSp/VEcQVZt/xBP6uWxPxUan1fk77gybKPrMGj+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w846OZHJLvgqOew8fpjWwIPlNbWkRRphTEgpmwg1Es0=;
	b=01ngY/rxbc0gWXwtYyS0DR7PACBS1FKepoALnJDXlH9pVqQOqmkj5bVVXi9mxfa7yaNZ
	 KdOzNe5nkA5LsrhJNIAwcV0YlMoe87/bXqfKi6isrgIDfFWKnmrPDSbW6Aimkiv7MdmWN
	 Xn6GLl0X1zwZ4Ugam8eVg0olN4jbgM19ZnF6dm3aWirRBHXCukG8XR+04We1Rp8Ilbp2W
	 0z0TjnxvGKKvJAbh4nHPi4l9AwFGsubiJAlIVgt2SibFXS+dNJIZJI5InCMzY+ziatxsT
	 rRuI3mJSLBrTW4yDCDx37CWTnOQc/l3s5fENS0MxIbJxcFhbB1B+su0R3hYaYmvlquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rp9Fe5Rq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09A6606A32D;
	Tue,  8 Dec 2026 16:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rp9Fe5Rq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49CE21F00936;
	Tue,  8 Dec 2026 16:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748250;
	bh=w846OZHJLvgqOew8fpjWwIPlNbWkRRphTEgpmwg1Es0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rp9Fe5RqZsHr8/hJOiqDdh8w3CgxJWO3oCxmsSkIfkHzfej80cg+IQD09VuniNkxm
	 BnjeaFHHhvTtkPYX83V/lzn6WeFp7wplFB+YVRibQ5ej2GRUCjwEm7OKL5pRdIyyRf
	 tDmqDgsQuNmJVRZcFRUOjqRlwymRdeK7jtnQ1MIqcfxfH+3AIIG/jvk2Vq+mbVYaZf
	 wmaN9ZhcAnYKua9A7QJkgR6gS8hyYTRibLH3QUGPqiZcCUxmzpS3rp6UYUvkvS9EG9
	 vpTvwA9MWaSYtlo+lw+/nBLH5nPnAU6mSfeS0wyTkVK3d8e1/ow02usKa0DAoZkzDy
	 3gL/AJVB0a85Q==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	johan@kernel.org,
	david.m.ertman@intel.com,
	iweiny@kernel.org,
	leon@kernel.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	igor.korotin@linux.dev,
	bhelgaas@google.com,
	kwilczynski@kernel.org,
	markus.probst@posteo.de,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 0/7] rust: treewide: remove driver unbind callbacks
Date: Tue,  8 Dec 2026 17:44:02 +0100
Message-ID: <20261208164402.887515-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112005455.1224352-1-dakr@kernel.org>
References: <20261112005455.1224352-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 12 Nov 2026 01:52:54 +0100, Danilo Krummrich wrote:
> [PATCH 0/7] rust: treewide: remove driver unbind callbacks

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/7] rust: pci: remove the unbind() callback
      commit: 9e6b9ff01bf6
[2/7] rust: platform: remove the unbind() callback
      commit: d6e06f2a3a78
[3/7] rust: auxiliary: remove the unbind() callback
      commit: 14f249e49eba
[4/7] rust: serdev: remove the unbind() callback
      commit: f8b96c650fa2
[5/7] rust: i2c: remove the unbind() callback
      commit: 9e59b6c05ee6
[6/7] rust: usb: remove the disconnect() callback
      commit: 03f129eda812
[7/7] rust: driver: document teardown through destructors
      commit: 71ecf74d5007

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
