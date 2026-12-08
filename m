Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756484;
	b=meYhQTYI9tYiALfSUOjySWI8qZshxbcA0E+vtOyvSvvFcXqP2lgh605FdcWn94ryogAn
	 CfBREc3eJ1HMyOStALlfbCuUXvzAQuGcLlkVejE+m1vNj9A7URGgZ4uUItqiVg2sFR95z
	 3SJS+1LOvx7ijvtaUONcuxuhK6QrOvFxqq65Jb5CwMtErLdiqr+1ZiXHTd4wwoYoWykSm
	 rbxygWQulK35OV/UK7NZo5SJMoQeORWe+3w1Ur2uDj9e4buFgRBR3YGLe9IX22pnHdTCP
	 Or/9hko2qKxouOkL6Rpz0KIhwbopJ53EcJXKuR/UlWhG/dKbaK5tdcnrYdGdk5vgkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F5i5QVoJ9h3caNPCkVakpzsCGqx/OE4psQztPDV0EBs=;
	b=eTcEgMHULPzCSEYsAnxarb17nmGMYFvxLaGpzqYWm1MEGwx/A0ONdNaIUwshnyofxvmo
	 DombbSte3VUIxnUZ7OQbmFEoPO2NPHVq936MYTmccnZw8BGMsGni9x/6BOtz/wp0QFb7N
	 3Cu3+JM96vvraF3C+Avh+WC8pt+c2YQHnfgks0eLU6vJ1fZu5q5c77a7DghyUAaQiiuf8
	 33m7lj92b/SgSCZr9h0RdJf3uodqANwxGz7SAFGwAi49nbpcGKI2P5nM5LgF/hXZjU9HK
	 CIB/bEH7/fj+iym6wW0FrBwrv458LaGeUmthgei64GJg7ysYLzbzS7k4cMKftA6sTsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTCuUOd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C40606A32D;
	Tue,  8 Dec 2026 19:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTCuUOd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3041F0092B;
	Tue,  8 Dec 2026 19:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756484;
	bh=F5i5QVoJ9h3caNPCkVakpzsCGqx/OE4psQztPDV0EBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iTCuUOd+0Dcjk0alM/umVDKkxc1nEku6waj9q8CqBX5P0h8UZ1RkTZjFGFxfcusYt
	 7oJOjsrYlDJLtOxgFIfolcrtCLNiEFLbRsTOQ5VzaXFSWrf1jzgteOTqUO+HuXwMnx
	 xEZowTzQAvqA9CajhgFMpmJ7VKZf3cxcPnwWMJQ6cpqr7bsJIsoWhUlrgFo4EaqF1b
	 /aISH1EaX7dDk96PXe9cFqYL4JXPSr9qE/yGM/wTfY6xcDcylAn0OkzaJgBdzefSPf
	 0mF1r2PUrYlDBFHStNoq3CJC9ebA4N7cFIZJ5myQOX0iCL5Y0QDmAj70vHwm7pztzp
	 UsKhJsiO4erQQ==
Date: Tue, 8 Dec 2026 12:01:22 -0700
From: Keith Busch <kbusch@kernel.org>
To: Matthew Wood <thepacketgeek@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, Alex Williamson <alex@shazbot.org>,
	kvm@vger.kernel.org
Subject: Re: [PATCH v2 0/5] PCI/sysfs: Wait for config access lock in sysfs
 attributes
Message-ID: <axhUAgMO9OcyraYZ@kbusch-mbp>
References: <20261029192032.1325629-1-thepacketgeek@gmail.com>
 <CADvopvYQDLx81gDFNR8MAg9E010K3yJNEByAwawQHFahRYiXzA@mail.gmail.com>
 <CADvopvYBODrxGbO1B6YRWeyAanBPd8MPa9Obat0SuGD7HNxJYQ@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADvopvYBODrxGbO1B6YRWeyAanBPd8MPa9Obat0SuGD7HNxJYQ@mail.gmail.com>

On Mon, Nov 23, 2026 at 08:27:31AM -0800, Matthew Wood wrote:
> Checking in again on this, is there any feedback or concerns or do
> these changes make sense?

This still looks good to me and should probably get applied soon if it's
going to make the 7.5 merge window.
